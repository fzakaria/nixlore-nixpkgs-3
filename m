From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: Switch to Python 3
Date: Mon, 27 Jan 2020 21:22:19 +0000
Message-ID: <75877.c578958977@nixpkgs.nixlore.dev>
In-Reply-To: <75877@nixpkgs.nixlore.dev>
References: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877#issuecomment-578958977
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear maintainers,
you're cc'd in this issue because at least one of the packages you maintain (s.
list below) will fail to build after switching SCons to Python 3.

If you're still actively using/maintaining your package it would be nice if you
could try to make the build work e.g. by following these steps:
- Check if a new version is available that supports Python 3
- Check if an upstream patch/PR/issue already exits
  - If there is a stale PR/issue it would most likely make sense to add a
    comment (triage)
- Optional: Check if a trivial patch can be written to support Python 3 (e.g. if
  it only fails due to a few "print" statements)
- Open an upstream issue (https://pythonclock.org/)
- Report the results back to this PR
  - Feel free to reply very briefly, but a link to the PR/commit would be nice
  - If e.g. the new version / patch doesn't work with Python 2 anymore you can
    either provide a link to the commit and I'll cherry-pick it into this PR or
    we can already merge a version of SCons that uses Python 3 into Nixpks.

Please also reply here if you're not maintaining your package anymore or if
there isn't an easy solution to make it work with Python 3.

Thanks in advance :heart: :)

### List of packages that don't build with Python 3

**[Link to the build log](https://gist.github.com/primeos/170da8f86041023474736f14ba78d850)**

- btanks: @viric (no `meta.maintainers`)
- bombono: @symphorien
- dxx-rebirth: @peterhoeg
- fceux: @scubed2 (no `meta`)
- globulation2 (glob2): @7c6f434c
- gpsd: @bjornfor @rasendubi
- gringo: @hakuch
- jackmix: @kampfschlaefer
- lprof: @marcweber
- mongodb: @bluescreen303 @offlinehacker @cstrahan
- mypaint: @cillianderoiste @jtojnar
- nsis: @pedropombeiro (old username in `maintainer-list.nix`: @PombeirP)
- pingus: @7c6f434c
- rhvoice: @berce
- serf: @orivej @7c6f434c
- swift-im / swiften: @orivej @twey
- tdm: @cizra
- vdrift: @viric
- xboxdrv: @fuuzetsu (no `meta`)
- ffado: @cillianderoiste (`AttributeError: module 'posixpath' has no attribute 'walk'`)
- toluapp: @vrthra (`AttributeError: '_io.TextIOWrapper' object has no attribute 'xreadlines'`)
