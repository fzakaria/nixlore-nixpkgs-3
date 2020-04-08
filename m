From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:26:05 +0000
Message-ID: <84122.rc405221975@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405221975
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -3,18 +3,16 @@ pkgs: with pkgs.lib;
> [...]
>  
>    # Escape a path according to the systemd rules, e.g. /dev/xyzzy
>    # becomes dev-xyzzy.  FIXME: slow.
>    escapeSystemdPath = s:
> -   replaceChars ["/" "-" " "] ["-" "\\x2d" "\\x20"]
> -   (removePrefix "/" s);
> +    replaceChars [ "/" "-" " " ] [ "-" "\\x2d" "\\x20" ]
> +      (removePrefix "/" s);

even though the developer put `removePrefix` align with function, this got indented. I somehowe agree to distinct between the function and function argument.
