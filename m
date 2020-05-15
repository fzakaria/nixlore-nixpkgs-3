From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mermaid-cli: init 8.4.8
Date: Fri, 15 May 2020 11:19:11 +0000
Message-ID: <87766.c629179844@nixpkgs.nixlore.dev>
In-Reply-To: <87766@nixpkgs.nixlore.dev>
References: <87766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87766#issuecomment-629179844
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works! Thank you!

Glad to hear that!


>```
> # Diagrams as code.
> 
> { pkgs, ... }:
> let
>   mermaid-cli = pkgs.writeScriptBin "mmdc" ''
>     #!${pkgs.mpr.stdenv.shell}
>     exec ${pkgs.mpr.nodePackages.mermaid-cli}/bin/mmdc \
>     --set PUPPETEER_EXECUTABLE_PATH ${pkgs.mpr.chromium.outPath}/bin/chromium \
>     "$@" \
>     --cssFile ${./mermaid.css} \
>     --configFile ${./mermaid.json}
>   '';
> in { environment.systemPackages = [ mermaid-cli ]; }
>```

You should not need `#!${pkgs.mpr.stdenv.shell}` as this is added if you used `writeShellScriptBin`. Other than that this should work definitely fine.

@svanderburg are we good to merge this?
