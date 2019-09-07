From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP nixos/sks: init script: build from .{gpg=>pgp} files
Date: Sat, 07 Sep 2019 15:51:08 +0000
Message-ID: <68238.rc321973941@nixpkgs.nixlore.dev>
In-Reply-To: <68238.patch.561071f181d5@nixpkgs.nixlore.dev>
References: <68238@nixpkgs.nixlore.dev> <68238.patch.561071f181d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68238#discussion_r321973941
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sks.nix b/nixos/modules/services/security/sks.nix
> @@ -116,7 +116,7 @@ in {
>            ${lib.optionalString (cfg.webroot != null)
>              "ln -sfT \"${cfg.webroot}\" web"}
>            mkdir -p dump
> -          ${sksPkg}/bin/sks build dump/*.gpg -n 10 -cache 100 || true #*/
> +          ${sksPkg}/bin/sks build dump/*.pgp -n 10 -cache 100 || true #*/

Good idea, thanks :) Should've been `.pgp` in the first place.

Can you please change the suffix in the documentation of the `enable` option as well?
