From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Sat, 22 Aug 2026 18:51:06 +0000
Message-ID: <545530.rc3836760063@nixpkgs.nixlore.dev>
In-Reply-To: <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.patch.6ad4e77abf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r3836760063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822185106.ItF94p4aHvzohCNCCGhT5GY3xSKiICxC0sFC5jln1-Y@z>

> diff --git a/pkgs/by-name/on/oneclient/package.nix b/pkgs/by-name/on/oneclient/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +          wayland
> +        ]
> +        ++ lib.optional textToSpeechSupport flite
> +        ++ additionalLibs
> +      );
> +    in
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      ${lib.getExe rcodesign} sign \

Please add that to nativeBuildInputs indead
