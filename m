From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Sat, 20 May 2017 14:43:42 +0000
Message-ID: <25907.rc117610829@nixpkgs.nixlore.dev>
In-Reply-To: <25907.rc117603307@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.rc117603307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r117610829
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

The only way according the the team developing it to set that db_url is as a runtime parameter (there's no app.properties or anything yet to store parameters), so if someone launches the app and has credentials in the db_url, anyone on the system can run a ps and see those credentials. Once a config system is added for the application, I completely agree that keeping the credentials out of the nix store is the better way to go or better yet encrypting in the store if RFC 0005 gets implemented.
