From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsleuth: init at 1.2.0
Date: Wed, 04 Jun 2025 20:24:01 +0000
Message-ID: <413976.rc2127379410@nixpkgs.nixlore.dev>
In-Reply-To: <413976.rc2127376460@nixpkgs.nixlore.dev>
References: <413976@nixpkgs.nixlore.dev> <413976.rc2127376460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413976#discussion_r2127379410
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250604202401.itt9RcY14SUdivrB-qXKpnN-cW9W1Bomf0ksvw9Etsg@z>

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

Ok. Interesting
