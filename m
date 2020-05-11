From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znapzend: Use generic mbuffer path
Date: Mon, 11 May 2020 04:22:03 +0000
Message-ID: <87280.rc422771971@nixpkgs.nixlore.dev>
In-Reply-To: <87280.patch.c46b26b9ad63@nixpkgs.nixlore.dev>
References: <87280@nixpkgs.nixlore.dev> <87280.patch.c46b26b9ad63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87280#discussion_r422771971
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
> @@ -411,7 +412,7 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    environment.systemPackages = [ pkgs.znapzend ];
> +    environment.systemPackages = [ pkgs.znapzend ] ++ optional ((filterAttrs (_: v: v.enable && v.mbuffer.enable) cfg.zetup) != {}) pkgs.mbuffer;

Oh and this shouldn't be needed, there's `mbuffer` in the services `path` below already
