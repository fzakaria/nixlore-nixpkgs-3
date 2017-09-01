From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicityBackup module: init at v1.3.0
Date: Fri, 01 Sep 2017 18:17:57 +0000
Message-ID: <28850.rc136636482@nixpkgs.nixlore.dev>
In-Reply-To: <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev> <28850.patch.3756e4fe68e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850#discussion_r136636482
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity-backup.nix b/nixos/modules/services/backup/duplicity-backup.nix
> @@ -0,0 +1,174 @@
> [...]
> +          text = (duplicityBackupConfig cfg);
> +        };
> +        target = "duplicity-backup.conf";
> +        mode = "0400";
> +      }
> +    ];
> +
> +    system.activationScripts.duplicity-backup = stringAfter [

You can do this in the service's `preStart`. Then it'll run only when the service is started, not on all nixos system activations (likely to be a waste of time).
