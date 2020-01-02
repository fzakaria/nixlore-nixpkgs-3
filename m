From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/apropos: init
Date: Thu, 02 Jan 2020 22:11:08 +0000
Message-ID: <76841.rc362649314@nixpkgs.nixlore.dev>
In-Reply-To: <76841.patch.a0d28eca7a20@nixpkgs.nixlore.dev>
References: <76841@nixpkgs.nixlore.dev> <76841.patch.a0d28eca7a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76841#discussion_r362649314
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/apropos.nix b/nixos/modules/misc/apropos.nix
> @@ -0,0 +1,33 @@
> [...]
> +  cfg = config.documentation.apropos;
> +
> +in
> +
> +{
> +
> +  options.documentation.apropos = {
> +      enable = mkOption {

I think this whole config can be moved to `documentation.nix` under the `mkIf cfg.man.enable` without an additional `.enable` option if it can be done at build time.
