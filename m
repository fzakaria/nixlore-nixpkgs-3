From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: support phases with buildCommand?
Date: Sun, 18 Aug 2019 12:19:05 +0000
Message-ID: <66826.c522316935@nixpkgs.nixlore.dev>
In-Reply-To: <66826@nixpkgs.nixlore.dev>
References: <66826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66826#issuecomment-522316935
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is pretty ugly, any suggestions?:
```nix
rec {
    runner' = writeShellScriptBin "wikidpad" ''
      cd ${src}
      ${python}/bin/python ${src}/WikidPad.py
      '';

    runner = stdenv.mkDerivation {
      name = "wikidpad";
      unpackPhase = ":";
      installPhase = ''
        mkdir -p "$out"
        cp -r "${runner}/bin" "$out"
        '';
      nativeBuildInputs = [ wrapGAppsHook ];
      buildInputs = [ wxGTK.gtk ];      
      };
}
```

Hm. Ok, so the phase overrides would still be necessary.
If phases worked one could do:
```nix
{
    runner = writeShellScriptBin "wikidpad" ''
      cd ${src}
      ${python}/bin/python ${src}/WikidPad.py
      ''.overrideAttrs (a: {
        unpackPhase = ":";
        installPhase = ''
          mkdir -p "$out"
          cp -r "${runner}/bin" "$out"
          '';
        nativeBuildInputs = [ wrapGAppsHook ];
        buildInputs = [ wxGTK.gtk ];      
        });
}
```

An alternative _for this specific case_ would be if trivial builders took a `...` argument which they passed on to `runCommand`. Looks like I forgot to open an issue for that.
