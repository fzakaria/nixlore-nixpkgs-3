From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Thu, 28 May 2020 21:55:18 +0000
Message-ID: <89034.rc432146115@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r432146115
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/default.nix b/pkgs/development/python-modules/nassl/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +        url = "https://www.openssl.org/source/${name}.tar.gz";
> +        sha256 = "1zqb1rff1wikc62a7vj5qxd1k191m8qif5d05mwdxz2wnzywlg72";
> +      };
> +      configureFlags = oldAttrs.configureFlags ++ nasslOpensslFlagsCommon;
> +      patches = [ ];
> +      buildInputs = oldAttrs.buildInputs ++ [ zlibStatic ];
> +    }
> +  );

Is there any support for newer versions of openssl?

```
$ nix-build ./nixpkgs/ -A python3Packages.sslyze
error: Package ‘openssl-1.0.2e’ in /home/jon/.cache/nixpkgs-review/pr-89034-2/nixpkgs/pkgs/development/libraries/openssl/default.nix:135 is marked as insecure, refusing to evaluate.


Known issues:
 - Support for OpenSSL 1.0.2 ended with 2019.

You can install it anyway by whitelisting this package, using the
following methods:

a) for `nixos-rebuild` you can add ‘openssl-1.0.2e’ to
   `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
   like so:

     {
       nixpkgs.config.permittedInsecurePackages = [
         "openssl-1.0.2e"
       ];
     }

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
‘openssl-1.0.2e’ to `permittedInsecurePackages` in
~/.config/nixpkgs/config.nix, like so:

     {
       permittedInsecurePackages = [
         "openssl-1.0.2e"
       ];
     }


(use '--show-trace' to show detailed location information)
```
