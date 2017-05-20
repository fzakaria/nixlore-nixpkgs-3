From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 06:29:01 +0000
Message-ID: <25907.rc117603307@nixpkgs.nixlore.dev>
In-Reply-To: <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117603307
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/passopolis.nix b/nixos/modules/services/misc/passopolis.nix
> @@ -0,0 +1,63 @@
> [...]
> +        default = false;
> +        description = "
> +          Enable passopolis password manager service.
> +        ";
> +      };
> +
> +      db_url = mkOption {
> +        default = "jdbc:postgresql://localhost:5432/passopolis";

If this url contains database passwords, it would be better if the url can be also stored outside of nix store in a file.
