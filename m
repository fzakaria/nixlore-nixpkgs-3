From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/programs/kopia: init
Date: Sat, 25 Jul 2026 15:59:53 +0000
Message-ID: <516018.rc3650470053@nixpkgs.nixlore.dev>
In-Reply-To: <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
References: <516018@nixpkgs.nixlore.dev> <516018.patch.d509e59ab30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018#discussion_r3650470053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725155953.Idz5yeuzcKE6SIxfb_DzAOC2glu64IWqM33FjSEj02U@z>

> diff --git a/nixos/modules/programs/kopia.nix b/nixos/modules/programs/kopia.nix
> @@ -0,0 +1,96 @@
> [...]
> +            ];
> +          };
> +    in
> +    lib.mkMerge [
> +      (lib.mkIf cfg.enable {
> +        environment.systemPackages = [ kopiaFinal ];
> +      })
> +      (lib.mkIf cfg.ui.enable {

Does it make sense to only enable the ui and not the package itself?
