From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Fri, 13 Nov 2026 19:19:01 +0000
Message-ID: <545530.rc4567588071@nixpkgs.nixlore.dev>
In-Reply-To: <545530.rc3836760063@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.rc3836760063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r4567588071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113191901.jrPpVnlqjZTpqbsYbnnqewyCDLKI7_9CkNVinEAsYs0@z>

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

yep
