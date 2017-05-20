From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 14:05:28 +0000
Message-ID: <25907.rc117610221@nixpkgs.nixlore.dev>
In-Reply-To: <25907.rc117603307@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.rc117603307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117610221
X-GitHub-Login: disassembler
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

From what I can tell, the app doesn't support authenticated database url's at this time. I'm not a java programmer, so I could be wrong. Where would you persist the credentials if it could potentially contain user/password?
