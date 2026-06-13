From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:06:52 +0000
Message-ID: <513364.rc3408733457@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408674566@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408674566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408733457
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613230652.1PdrG3O495S3fawgKDn_dwBfFBE7BUcWfFS7K0m-mBM@z>

> diff --git a/nixos/modules/programs/linuxcnc.nix b/nixos/modules/programs/linuxcnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  options.programs.${moduleName} = {
> +
> +    enable = lib.options.mkEnableOption moduleName;
> +
> +    package =
> +      (lib.options.mkPackageOption pkgs "linuxcnc" {
> +        default = [ "linuxcnc" ];

Right, adjusted accordingly.
