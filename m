From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 22:57:24 +0000
Message-ID: <595036.rc4792741234@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4792741234
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203225724.LxgA1Pb1_T1kohVu6dftIYsiXls3M-8mCRhRQh3thK8@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    "-DMOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json"
> +    "-DMOCKTAIL_DEFAULT_DOWNLOAD_SOURCES_MANIFEST=${placeholder "out"}/share/mocktail/metadata/roblox_download_sources.json"
> +    "-DBUILD_TESTING=OFF"
> +  ];
> +
> +  postInstall = ''
> +    rm $out/bin/mocktail
> +    makeWrapper $out/lib/mocktail/mocktail $out/bin/mocktail \

```suggestion
    makeWrapper $out/libexec/mocktail/mocktail $out/bin/mocktail \
```
