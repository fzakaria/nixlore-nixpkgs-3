From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 23:20:48 +0000
Message-ID: <32732.c352218783@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352218783
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes I noticed it not working (worked before due to cache I'm guessing).

The code I came up with:
```
    fetchurl_private = opts: pkgs.fetchurl (opts // {
      netrcPhase = ''
        if [ -z "''$NIX_JFROG_USERNAME" -o -z "''$NIX_JFROG_PASSWORD" ]; then
          echo "Error: NIX_JFROG_USERNAME and NIX_JFROG_PASSWORD environment variables not set" >&2
          exit 1
        fi
        cat > netrc <<EOF
        machine ***
                login ''$NIX_JFROG_USERNAME
                password ''$NIX_JFROG_PASSWORD
        EOF
      '';
      netrcImpureEnvVars = [ "NIX_JFROG_USERNAME" "NIX_JFROG_PASSWORD" ];
    });
```
Using it in buldMaven:
```
    pkgs = import <nixpkgs> {
      config.packageOverrides = pkgs: {
        buildMaven = pkgs.buildMaven.override {
          fetchurl = fetchurl_private;
        };
      };
    };
```
Then stopping nix-daemon. I'm under OSX, so:
```
sudo launchctl stop org.nixos.nix-daemon
```
And starting the daemon manually:
```
sudo NIX_JFROG_USERNAME=*** NIX_JFROG_PASSWORD=*** /nix/store/4j9jacx8mjd4jlj53wvymyhxq7dqyj5d-nix-1.11.14/bin/nix-daemon
```
This seems to be working. It is quite a chore though. Instructing others to do the same would be less than ideal.

Is it viable to have a global netrc file, configured in nix.conf, that nix-daemon picks up and passes to every fetchurl call (maybe have the contents of the netrc file be encoded as env variables, so that it can be passed to sandboxes more easily)? If so, I could look into working on such a feature.
