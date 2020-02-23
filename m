From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: init at 0.26.2
Date: Sun, 23 Feb 2020 16:54:51 +0000
Message-ID: <73941.rc383020648@nixpkgs.nixlore.dev>
In-Reply-To: <73941.patch.2f0824d7823c@nixpkgs.nixlore.dev>
References: <73941@nixpkgs.nixlore.dev> <73941.patch.2f0824d7823c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73941#discussion_r383020648
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  # Fix: "gsiDeclQMessageLogger.cc:126:42: error: format not a string literal
> +  # and no format arguments [-Werror=format-security]"
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with lib; {
> +    description = "High performance layout viewer and editor with support for GDS and OASIS";
> +    license = with licenses; [ gpl3 ];
> +    homepage = https://www.klayout.de/;

```suggestion
    homepage = "https://www.klayout.de/";
```
