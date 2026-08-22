From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient{,-unwrapped}: init at 2.16.0
Date: Sat, 22 Aug 2026 22:08:34 +0000
Message-ID: <545530.rc3837131112@nixpkgs.nixlore.dev>
In-Reply-To: <545530.rc3836760063@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.rc3836760063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r3837131112
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822220834.75Uhr4Pt5-dxjoeDf_FHUB4hWmucnP8La2wfjRvbJX4@z>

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

It is already in `nativeBuildInputs` on Darwin:
```nix
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    cctools.libtool
    rcodesign
  ]
```

Do you mean instead of `${lib.getExe rcodesign}` I should invoke `rcodesign` directly?
