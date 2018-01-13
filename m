From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: myEnvFun incorrectly munges setup.sh
Date: Sat, 13 Jan 2018 22:59:20 +0000
Message-ID: <33843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33843
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At https://github.com/nixos/nixpkgs-channels/blob/nixpkgs-unstable/pkgs/misc/my-env/default.nix#L82 we see the following `sed` statement:

```
    sed -e 's@set -e@@' \
        -e 's@assertEnvExists\s\+NIX_STORE@:@' \
        -e 's@trap.*@@' \
        -e '1i initialPath="${toString initialPath}"' \
        "$setupNew" > "$s"
```

However, the `setup.sh` source file doesn't begin with `set -e`, but `set -eu`, resulting in a final output that looks like this:

```
initialPath="... lots of stuff ..."
u
set -o pipefail
```

I only noticed this when I created a local shell script named `u`, which was then getting invoked with every environment load.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33843
