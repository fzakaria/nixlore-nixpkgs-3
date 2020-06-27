From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sat, 27 Jun 2020 23:35:17 +0000
Message-ID: <86169.rc446579010@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc445541750@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc445541750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446579010
X-GitHub-Login: jraygauthier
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

I can push this tentative patch and then provide assistance with further experimentation? Would you like to be added as maintainer?
