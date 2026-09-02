From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fstrim: disable by default in containers
Date: Wed, 02 Sep 2026 17:51:38 +0000
Message-ID: <556531.rc3917046443@nixpkgs.nixlore.dev>
In-Reply-To: <556531.patch.f110d4e444be@nixpkgs.nixlore.dev>
References: <556531@nixpkgs.nixlore.dev> <556531.patch.f110d4e444be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556531#discussion_r3917046443
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260902175138.qLMj1i_ul0XPWvhpi2eN52MC8yUZaVyBXpa4Fd_sRGs@z>

> diff --git a/nixos/modules/services/misc/fstrim.nix b/nixos/modules/services/misc/fstrim.nix
> @@ -17,7 +17,8 @@ in
>        enable = (
>          lib.mkEnableOption "periodic SSD TRIM of mounted partitions in background"
>          // {
> -          default = true;
> +          default = !config.boot.isContainer;

Maybe this would warrant a release note, just in case someone is depending on this with passthroughed SSDs?
