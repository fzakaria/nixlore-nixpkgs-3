From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.6.0
Date: Sun, 06 Dec 2026 13:09:33 +0000
Message-ID: <595036.rc4816894378@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4816894378
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206130933.LoZsXQeKxCjwhs8u8iLSbDCyjqpVJzmMjD-BnTRTb5Y@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    "-DMOCKTAIL_DEFAULT_COMPATIBILITY_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_compatibility.json"
> +    "-DMOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json"
> +    "-DMOCKTAIL_DEFAULT_DOWNLOAD_SOURCES_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_download_sources.json"
> +    "-DBUILD_TESTING=OFF"
> +  ];
> +
> +  postInstall = ''
> +    rm $out/bin/mocktail

I'm pretty sure the `rm` isn't necessary.
