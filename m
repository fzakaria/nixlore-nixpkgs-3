From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Fri, 15 May 2020 01:06:22 +0000
Message-ID: <87766.c628965394@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-628965394
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works! Thank you!

I don't suppose you can tell me how to add custom configuration files to the derivation options?

Here's what I have:
```
# Diagrams as code.

{ pkgs, ... }:
let
  mermaid-cli = pkgs.writeScriptBin "mmdc" ''
    #!${pkgs.mpr.stdenv.shell}
    exec ${pkgs.mpr.nodePackages.mermaid-cli}/bin/mmdc \
    --set PUPPETEER_EXECUTABLE_PATH ${pkgs.mpr.chromium.outPath}/bin/chromium \
    "$@" \
    --cssFile $/out/mermaid.css \
    --configFile $/out/mermaid.json
  '';
in { environment.systemPackages = [ mermaid-cli ]; }
```

In case you're curious, here's my intention. It's to support generation of nice high-res PNGs on the command line without a browser: https://github.com/mermaidjs/mermaid.cli/issues/3#issuecomment-628954045
