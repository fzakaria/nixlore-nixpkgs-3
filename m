From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: init at 1.6.0
Date: Fri, 07 Dec 2018 10:35:47 +0000
Message-ID: <51637.rc239762551@nixpkgs.nixlore.dev>
In-Reply-To: <51637.patch.c710cc398bc5@nixpkgs.nixlore.dev>
References: <51637@nixpkgs.nixlore.dev> <51637.patch.c710cc398bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51637#discussion_r239762551
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-cli/default.nix b/pkgs/tools/security/bitwarden-cli/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ nodejs ];
> +  buildCommand = ''
> +    unpackPhase  
> +    cd "$sourceRoot"
> +    export HOME="."
> +
> +    npm install

This doesn't work with sandbox enabled:
```
❯ nix-build . -A bitwarden-cli
these derivations will be built:
  /nix/store/fl04p4fz7x2nv4xb4cxqlqzrmikgx6ky-bitwarden-cli-v1.6.0.drv
building '/nix/store/fl04p4fz7x2nv4xb4cxqlqzrmikgx6ky-bitwarden-cli-v1.6.0.drv'...
unpacking source archive /nix/store/db36n4ifdw3qlygqaj9z8b3v1ifnhs0l-source
source root is source
npm ERR! cb() never called!

npm ERR! This is an error with npm itself. Please report this error at:
npm ERR!     <https://npm.community>

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/source/.npm/_logs/2018-12-07T10_35_36_167Z-debug.log
builder for '/nix/store/fl04p4fz7x2nv4xb4cxqlqzrmikgx6ky-bitwarden-cli-v1.6.0.drv' failed with exit code 1
error: build of '/nix/store/fl04p4fz7x2nv4xb4cxqlqzrmikgx6ky-bitwarden-cli-v1.6.0.drv' failed
```
