From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Thu, 15 Mar 2018 23:00:29 +0000
Message-ID: <36927.rc174957773@nixpkgs.nixlore.dev>
In-Reply-To: <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.patch.fdf0f037be55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174957773
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,492 @@
> [...]
> +            example = "cat /path/to/passphrase_file";
> +          };
> +
> +          encryption.passphrase = mkOption {
> +            type = with types; nullOr str;
> +            description = ''
> +              The passphrase the backups are encrypted with.
> +              Mutually exclusive with <option>passCommand</option>.

Please add a warning that the passphrase will be world readable in the Nix store, and recommend to use the "passCommand" option instead.
