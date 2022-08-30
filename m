From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using nerd-fonts to patch arbitrary fonts
Date: Tue, 30 Aug 2022 08:19:00 +0000
Message-ID: <44329.c1231320628@nixpkgs.nixlore.dev>
In-Reply-To: <44329@nixpkgs.nixlore.dev>
References: <44329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44329#issuecomment-1231320628
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime it's also possible to [install just the symbols](https://github.com/zeorin/dotfiles/blob/7d1aebc2935b48af05f6698e283802647864040e/nixpkgs/home.nix#L2979-L3010) (called "Symbols Nerd Font"):

```nix
      # Nerd Fonts but just the symbols
      # Set FontConfig to use it as a fallback for most monospaced fonts
      (stdenv.mkDerivation {
        pname = "symbols-nerd-font";
        version = "2.2.0";
        src = fetchFromGitHub {
          owner = "ryanoasis";
          repo = "nerd-fonts";
          rev = "FontPatcher";
          sha256 = "ORQUN4oMxgf9y1K0cQqgiREefk6edbvmRFPQ5G4uKwo=";
          sparseCheckout = ''
            10-nerd-font-symbols.conf
            patched-fonts/NerdFontsSymbolsOnly
          '';
        };
        dontConfigure = true;
        dontBuild = true;
        installPhase = ''
          runHook preInstall

          fontconfigdir="$out/etc/fonts/conf.d"
          install -d "$fontconfigdir"
          install 10-nerd-font-symbols.conf "$fontconfigdir"

          fontdir="$out/share/fonts/truetype"
          install -d "$fontdir"
          install "patched-fonts/NerdFontsSymbolsOnly/complete/Symbols-2048-em Nerd Font Complete.ttf" "$fontdir"

          runHook postInstall
        '';
        enableParallelBuilding = true;
      })
```

It includes a fontconfig that sets it up as a fallback for most programming fonts so you don't have to patch. Patching can give better results, but this is handy in a pinch.
