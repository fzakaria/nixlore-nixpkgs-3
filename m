From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Thu, 15 Mar 2018 23:25:07 +0000
Message-ID: <36927.rc174961901@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc174957131@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc174957131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r174961901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,492 @@
> [...]
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        # Only run when no other process is using CPU or disk
> +        CPUSchedulingPolicy = "idle";
> +        IOSchedulingClass = "idle";
> +        ProtectSystem = "full";
> +        #FIXME:

The things necessary to use `ProtectSystem = "strict"`:
- assert that `createHome == true` (or don't assert it and just try to create the directory)
- create `$HOME/{.config,.cache}/borg`
