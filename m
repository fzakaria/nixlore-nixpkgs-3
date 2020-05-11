From: "SlothOfAnarchy" <SlothOfAnarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/znapzend: Use generic mbuffer path
Date: Mon, 11 May 2020 12:27:14 +0000
Message-ID: <87280.rc423002611@nixpkgs.nixlore.dev>
In-Reply-To: <87280.rc422771971@nixpkgs.nixlore.dev>
References: <87280@nixpkgs.nixlore.dev> <87280.rc422771971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87280#discussion_r423002611
X-GitHub-Login: SlothOfAnarchy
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

Yes, it also works without it.
