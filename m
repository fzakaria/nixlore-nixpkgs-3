From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cloudflare not supported by ddclient configuration
Date: Sun, 18 Jun 2017 11:58:05 +0000
Message-ID: <26691.c309273257@nixpkgs.nixlore.dev>
In-Reply-To: <26691@nixpkgs.nixlore.dev>
References: <26691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26691#issuecomment-309273257
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my workaround in case someone is interested:

```
    services.ddclient = {
      enable = true;
      server = "www.cloudflare.com";
      username = "my@email.com";
      password = "myglobalapi";
      protocol = "cloudflare";
      domain = "";
      extraConfig = ''
        zone=mydomain1.com
        mydomain1.com
        zone=mydomain2.com
        mydomain2.com
      '';

    nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
      ddclient = super.ddclient.overrideAttrs (
        oldAttrs: rec {
          buildInputs = oldAttrs.buildInputs ++ [ pkgs.perlPackages.JSONAny ];
        }
      );
    };
```
