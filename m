From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Thu, 19 Dec 2019 21:07:13 +0000
Message-ID: <76063.rc360117177@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360117177
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,218 @@
> [...]
> +          {
> +            duration = 3600;
> +            command = ''
> +              ${pkgs.systemd}/bin/systemctl suspend
> +            '';
> +          }
> +        ];
> +        type = types.uniq (types.listOf (types.submodule {

Any (obvious) reason I'm missing we you use `types.uniq` here? :)
