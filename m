From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: use coercedTo instead of apply on `paths`
Date: Thu, 10 Jan 2019 14:51:36 +0000
Message-ID: <53756.rc246787930@nixpkgs.nixlore.dev>
In-Reply-To: <53756.patch.76e0c5176d74@nixpkgs.nixlore.dev>
References: <53756@nixpkgs.nixlore.dev> <53756.patch.76e0c5176d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53756#discussion_r246787930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -191,10 +191,9 @@ in {
>          options = {
>  
>            paths = mkOption {
> -            type = with types; either path (listOf str);
> +            type = with types; coercedTo path lib.singleton (listOf str);

```suggestion
            type = with types; coercedTo str lib.singleton (listOf str);
```
I seem to have forgotten this occurence when I last touched it.
