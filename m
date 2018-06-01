From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add s3CredentialsFile option
Date: Fri, 01 Jun 2018 10:01:22 +0000
Message-ID: <41343.rc192351449@nixpkgs.nixlore.dev>
In-Reply-To: <41343.patch.c61aad65744c@nixpkgs.nixlore.dev>
References: <41343@nixpkgs.nixlore.dev> <41343.patch.c61aad65744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41343#discussion_r192351449
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -14,7 +14,15 @@ with lib;
>              Read the repository password from a file.
>            '';
>            example = "/etc/nixos/restic-password";
> +        };
>  
> +        s3CredentialsFile = mkOption {
> +          type = types.str;

I suppose it should have a default value: 

```
type = with types; nullOr str;
default = null;
```
