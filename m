From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Sun, 28 Jul 2019 17:35:04 +0000
Message-ID: <65397.rc308010829@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308010829
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,536 @@
> [...]
> +      services.sympa.database.passwordFile =
> +        (mkDefault (toString (pkgs.writeTextFile {
> +          name = "sympa-database-password";
> +          text = cfg.database.password;
> +        })));
> +
> +      systemd.tmpfiles.rules = [
> +        "d '/run/sympa' 0755 ${user} ${group} - -"

Please don't do that. Instead, set `systemd.services.sympa.serviceConfig.RuntimeDirectory = "sympa";` and `RuntimeDirectoryPreserve=true`
