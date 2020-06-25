From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Thu, 25 Jun 2020 13:04:28 +0000
Message-ID: <86169.rc445541750@nixpkgs.nixlore.dev>
In-Reply-To: <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r445541750
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/node-composition.nix b/pkgs/applications/misc/gopass-ui/node-composition.nix
> @@ -0,0 +1,17 @@
> [...]
> +    inherit system;
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
> +
> +let
> +  nodeEnv = import ../../../development/node-packages/node-env.nix {
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;
> +    inherit nodejs;
> +    libtool = if pkgs.stdenv.isDarwin then pkgs.darwin.cctools else null;

Failed to build on darwin:
```sh
$ nix-build -A gopass-ui --show-trace
error: while evaluating the attribute 'buildPhase' of the derivation 'gopass-ui-0.7.0' at /Users/sikmir/Projects/nixpkgs/pkgs/applications/misc/gopass-ui/default.nix:30:3:
while evaluating the attribute 'buildInputs' of the derivation 'node_gopass-ui-0.7.0' at /Users/sikmir/Projects/nixpkgs/pkgs/development/node-packages/node-env.nix:397:7:
while evaluating 'getOutput' at /Users/sikmir/Projects/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /Users/sikmir/Projects/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:142:17, called from undefined position:
attribute 'darwin' missing, at /Users/sikmir/Projects/nixpkgs/pkgs/applications/misc/gopass-ui/node-composition.nix:11:44
```
