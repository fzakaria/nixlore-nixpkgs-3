From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Sat, 21 Mar 2020 16:20:42 +0000
Message-ID: <69130.rc396005827@nixpkgs.nixlore.dev>
In-Reply-To: <69130.rc395993616@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev> <69130.rc395993616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#discussion_r396005827
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/vimacs.nix b/pkgs/applications/editors/vim/vimacs.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, config, vim_configurable, macvim, vimPlugins
> +, useMacvim ? stdenv.isDarwin && (config.vimacs.macvim or true)
> +, vimacsExtraArgs ? "" }:
> +
> +stdenv.mkDerivation rec {
> +  name = "vimacs-${vimPlugins.vimacs.version}";

Done
