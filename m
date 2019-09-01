From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove dependencies on local-fs.target
Date: Sun, 01 Sep 2019 01:17:37 +0000
Message-ID: <67858.rc319740492@nixpkgs.nixlore.dev>
In-Reply-To: <67858.r282324382@nixpkgs.nixlore.dev>
References: <67858@nixpkgs.nixlore.dev> <67858.r282324382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67858#discussion_r319740492
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/crashplan.nix b/nixos/modules/services/backup/crashplan.nix
> @@ -27,7 +27,7 @@ with lib;
>        description = "CrashPlan Backup Engine";
>  
>        wantedBy = [ "multi-user.target" ];
> -      after    = [ "network.target" "local-fs.target" ];
> +      after    = [ "network.target" ];

[Same here](https://github.com/NixOS/nixpkgs/pull/67818).
