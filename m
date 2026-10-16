From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fstrim: disable by default in containers
Date: Fri, 16 Oct 2026 08:36:07 +0000
Message-ID: <556531.rc4292538470@nixpkgs.nixlore.dev>
In-Reply-To: <556531.rc3917046443@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev> <556531.rc3917046443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531#discussion_r4292538470
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016083607.6VgJmldPb2Egifq1H23QC00Q3-7Wm0_NHneAwR1pFQQ@z>

> diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
> @@ -17,7 +17,8 @@ in
>        enable = (
>          lib.mkEnableOption "periodic SSD TRIM of mounted partitions in background"
>          // {
> -          default = true;
> +          default = !config.boot.isContainer;

This is reasonable, and I have added the corresponding content, thx
