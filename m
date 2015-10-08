From: "thomas-morgan" <thomas-morgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LilyPond
Date: Thu, 08 Oct 2015 17:11:48 +0000
Message-ID: <10290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10290
X-GitHub-Login: thomas-morgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With NixOS 15.09 I get this error running LilyPond:

```
$ /run/current-system/sw/bin/lilypond
GNU LilyPond 2.18.2
warning: not relocating, no 2.18.2/ or current/ found under /run/current-system/sw/share/lilypond/
ERROR: In procedure primitive-load-path:
ERROR: Unable to find file "lily.scm" in load path
```

I can work around this (clumsily) by using an old version of `wrapProgram` in LilyPond's `postInstall`.  This `wrapProgram` differs by not including `-a "$0"`.

```
postInstall = ''
  wrapProgram() {
    local prog="$1"
    local hidden="$(dirname "$prog")/.$(basename "$prog")"-wrapped
    mv $prog $hidden
    makeWrapper $hidden $prog "$@"
  }

  for f in "$out/bin/"*; do
      wrapProgram "$f" --set GUILE_AUTO_COMPILE 0 \
                       --set PATH "${ghostscript}/bin"
  done
'';
```

This seems to be related to https://github.com/NixOS/nixpkgs/pull/9562.  Changing `argv[0]` apparently can break some users of `wrapProgram` as well as those of `makeWrapper`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10290
