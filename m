From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: disable patch chromium-gn-bootstrap-r14 for version 62
Date: Wed, 11 Oct 2017 15:10:11 +0000
Message-ID: <29941.c335843543@nixpkgs.nixlore.dev>
In-Reply-To: <29941@nixpkgs.nixlore.dev>
References: <29941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29941#issuecomment-335843543
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see what I did wrong here... So I tested building chromiumBeta without my patch on 17.09-release (which is still broken), and then I made the changes against master, not realizing the problem was commits not cherry picked to 17.09-release. The problem with 17.09 is it doesn't do any version checking at all for that patch:
```
    patches = [                                                                                                                                                           
      ./patches/nix_plugin_paths_52.patch                                                                                                                                 
      ./patches/chromium-gn-bootstrap-r14.patc
```

The commit that fixes that is `Thu Sep 21 02:32:40 2017 +0200 93aaeaccc2 chromium: separate patches for beta and dev builds  [Herwig Hochleitner]`

Without that patch, this happens on a build:
```
unpacking source archive /nix/store/wk91fg2394xg06fa39rll73546bs12iw-chromium-62.0.3202.29.tar.xz
source root is chromium-62.0.3202.29
setting SOURCE_DATE_EPOCH to timestamp 1505945226 of file chromium-62.0.3202.29/skia/ext/skia_commit_hash.h
patching sources
applying patch /nix/store/brdxf1dl5rlnxq3i7cyharnirgaq58jk-nix_plugin_paths_52.patch
patching file chrome/common/chrome_paths.cc
Hunk #1 succeeded at 76 (offset 8 lines).
Hunk #2 succeeded at 274 (offset 9 lines).
Hunk #3 succeeded at 282 (offset 9 lines).
Hunk #4 succeeded at 325 (offset 9 lines).
Hunk #5 succeeded at 360 (offset 9 lines).
applying patch /nix/store/wkc502916v4spj8rlsfmfyi507wci0mw-chromium-gn-bootstrap-r14.patch
patching file tools/gn/bootstrap/bootstrap.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
patch unexpectedly ends in middle of line
2 out of 2 hunks ignored -- saving rejects to file tools/gn/bootstrap/bootstrap.py.rej
builder for ‘/nix/store/56vnpc5fb0vnyvdm7y2l67jnbpnipa86-chromium-62.0.3202.29.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/vc7s7ghwy09fn02inb3pc9vjkdrls34r-chromium-beta-62.0.3202.29.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/vc7s7ghwy09fn02inb3pc9vjkdrls34r-chromium-beta-62.0.3202.29.drv’ failed

```
