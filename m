From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] morituri fails because of missing CDDB dependency
Date: Sat, 28 Nov 2015 07:31:30 +0000
Message-ID: <11318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11318
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to rip a CD with morituri (at least one that is not on MusicBrainz), morituri fails with the following message:
```
$ rip cd rip -U
WARNING: using default offset 0.
Install pycdio and run 'rip offset find' to detect your drive's offset.
Checking device /dev/sr0
eject: CD-ROM tray close command failed: Input/output error
CDDB disc id: 830a170a
MusicBrainz disc id Sk_yjKnzHChyKzedESUFC_oj1x0-
MusicBrainz lookup URL http://mm.musicbrainz.org/bare/cdlookup.html?toc=1+10+193942+150+15006+39353+53871+74629+87758+110028+125772+147799+166402&tracks=10&id=Sk_yjKnzHChyKzedESUFC_oj1x0-
Disc duration: 00:43:03.893, 10 audio tracks
Error: NotFoundException(ResponseError(),)
Continuing without metadata
Submit this disc to MusicBrainz at the above URL.

Could not import python module 'CDDB'
This module is part of python-CDDB.
See http://cddb-py.sourceforge.net/ for more information.

Traceback (most recent call last):
  File "/nix/store/yzrrrp1krv3x504n208js7hrlakc2czh-morituri-0.2.3/bin/.rip-wrapped", line 41, in <module>
    sys.exit(main.main(sys.argv[1:]))
  File "/nix/store/yzrrrp1krv3x504n208js7hrlakc2czh-morituri-0.2.3/lib/python2.7/site-packages/morituri/rip/main.py", line 50, in main   
    h.handleImportError(e)
  File "/nix/store/yzrrrp1krv3x504n208js7hrlakc2czh-morituri-0.2.3/lib/python2.7/site-packages/morituri/extern/deps/deps.py", line 128, in handleImportError
    self.handleMissingDependency(dep)
  File "/nix/store/yzrrrp1krv3x504n208js7hrlakc2czh-morituri-0.2.3/lib/python2.7/site-packages/morituri/extern/deps/deps.py", line 148, in handleMissingDependency
    d = distro.getDistroFromRelease()
  File "/nix/store/yzrrrp1krv3x504n208js7hrlakc2czh-morituri-0.2.3/lib/python2.7/site-packages/morituri/extern/deps/distro.py", line 74, in getDistroFromRelease
    raise DistroException('lsb_release binary not found')
morituri.extern.deps.distro.DistroException: lsb_release binary not found
```
This PR adds the missing CDDB dependency.  Unfortunately this is not enough, there is a bug in `rip cd rip -U` which has been [fixed since the latest release](https://github.com/thomasvs/morituri/commit/01f07c5ad90563dc258eba4134a2544d192d0a49), so I have updated morituri to the latest git revision as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11318
base-commit: 8cd52ce5f7cc8b949c77dc83b68188af7095de10
