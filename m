From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Sat, 26 Dec 2026 10:36:38 +0000
Message-ID: <382019.rc5060077822@nixpkgs.nixlore.dev>
In-Reply-To: <382019.patch.3be60e7690bd@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev> <382019.patch.3be60e7690bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019#discussion_r5060077822
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226103638.pv5QtxLqedDeJiY2JStwM8vzWtoa32LwGVb9wE99P7U@z>

> diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/fonts/truetype
> +    install -Dm644 SpaceGrotesk-${version}/ttf/static/*.ttf $out/share/fonts/truetype/
> +
> +    runHook postInstall
> +  '';

```suggestion
  nativeBuildHook = [
    installFonts
  ];
```
