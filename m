From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicityBackup module: init at v1.3.0
Date: Fri, 01 Sep 2017 18:16:39 +0000
Message-ID: <28850.rc136636221@nixpkgs.nixlore.dev>
In-Reply-To: <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev> <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850#discussion_r136636221
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity-backup.nix b/nixos/modules/services/backup/duplicity-backup.nix
> @@ -0,0 +1,174 @@
> [...]
> +    ${optionalString (cfg.exclude != []) ''EXCLIST=(
> +      ${concatMapStringsSep " " (x: ''"${x}"'') cfg.exclude}
> +    )''}
> +    ENCRYPTION="${if cfg.encryption.enable
> +      then "yes" else "no"
> +    }"
> +    ${optionalString cfg.encryption.enable ''
> +      PASSPHRASE="${cfg.encryption.passphrase}"

Note that the passphrase will end up in the Nix store. Is that a problem?
