From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium versions that match `puppeteer` release versions.
Date: Wed, 11 Nov 2020 23:25:29 +0000
Message-ID: <71179.c725718939@nixpkgs.nixlore.dev>
In-Reply-To: <71179@nixpkgs.nixlore.dev>
References: <71179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71179#issuecomment-725718939
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mermaid has since been merged which appears to use an arbitrary chromium version with puppeteer. Mermaid probably doesn't make very extensive use of puppeteer but it's notable that there's now an instance of using puppeteer with an unsupported chromium version in nixpkgs.

From `pkgs/development/node-packages/default.nix`:

```nix
    mermaid-cli = super."@mermaid-js/mermaid-cli".override (
    if stdenv.isDarwin
    then {}
    else {
      nativeBuildInputs = [ pkgs.makeWrapper ];
      prePatch = ''
        export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
      '';
      postInstall = ''
        wrapProgram $out/bin/mmdc \
        --set PUPPETEER_EXECUTABLE_PATH ${pkgs.chromium.outPath}/bin/chromium
      '';
    });
```
