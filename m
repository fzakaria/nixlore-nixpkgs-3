From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki-mcp-server: init at 0.25.0
Date: Mon, 14 Dec 2026 14:16:26 +0000
Message-ID: <575651.rc4914353787@nixpkgs.nixlore.dev>
In-Reply-To: <575651.rc4762287513@nixpkgs.nixlore.dev>
References: <575651@nixpkgs.nixlore.dev> <575651.rc4762287513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575651#discussion_r4914353787
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214141626.r47CY2SN1jMMouA8594FTMl-bh8qdX_9qTFtHyToXCE@z>

> diff --git a/pkgs/by-name/me/mediawiki-mcp-server/package.nix b/pkgs/by-name/me/mediawiki-mcp-server/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    jq # needed for preBuild
> +  ];
> +
> +  # Drop the `prepare` lifecycle script: npm runs it automatically after
> +  # `npm install` and it usually triggers a build/bundle step that
> +  # reaches for paths outside the Nix store.

done
