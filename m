From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsleuth: init at 1.2.0
Date: Wed, 04 Jun 2025 20:21:58 +0000
Message-ID: <413976.rc2127376460@nixpkgs.nixlore.dev>
In-Reply-To: <413976.patch.54d5e6d1da35@nixpkgs.nixlore.dev>
References: <413976@nixpkgs.nixlore.dev> <413976.patch.54d5e6d1da35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413976#discussion_r2127376460
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250604202158.9j3mIqwx0Q5AaDIz7OB--OGtBfiqUk_hWE-y2ziniNo@z>

> diff --git a/pkgs/by-name/ne/netsleuth/package.nix b/pkgs/by-name/ne/netsleuth/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}") # prevent double wrapping
> +  '';
> +
> +  meta = {
> +    description = "A simple utility for the calculation and analysis of IP subnet values, designed to simplify network configuration tasks.";

Just wondering if there is a convention to not start the description with an article?
Removed it btw
