From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Mon, 24 Apr 2017 07:48:42 +0000
Message-ID: <25143.c296562025@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296562025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For complex cases I usually use a shell script instead of an alias:

e.x.:
```nix
systemPackages = [
 (pkgs.writeScriptBin "rust-doc" ''
    #! ${pkgs.stdenv.shell} -e
    browser="$BROWSER"
    if [ -z "$browser" ]; then
      browser="$(type -P xdg-open || true)"
      if [ -z "$browser" ]; then
        browser="$(type -P w3m || true)"
        if [ -z "$browser" ]; then
          echo "$0: unable to start a web browser; please set \$BROWSER"
          exit 1
        fi
      fi
    fi
    exec "$browser" "${rustc.doc}/share/doc/rust/html/index.html"
 '')
];
```
