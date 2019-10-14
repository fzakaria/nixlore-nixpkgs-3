From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP Python: use NIX_PYTHONPATH everywhere instead of PYTHONPATH
Date: Mon, 14 Oct 2019 16:37:08 +0000
Message-ID: <71118.c541784675@nixpkgs.nixlore.dev>
In-Reply-To: <71118@nixpkgs.nixlore.dev>
References: <71118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71118#issuecomment-541784675
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to cause the package to appear twice during the pythonCatchConflictsPhase
```
checking for references to /build/ in /nix/store/1ysh1pxvgh71zkzsbglbwcrvamnw88n0-python3.7-atomicwrites-1.3.0...
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'atomicwrites':
  atomicwrites 1.3.0 (/nix/store/1ysh1pxvgh71zkzsbglbwcrvamnw88n0-python3.7-atomicwrites-1.3.0/lib/python3.7/site-packages)
  atomicwrites 1.3.0 (/build/atomicwrites-1.3.0)

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
builder for '/nix/store/761cgkm5nn73rs6vbw4n2ljh1nmbdi6l-python3.7-atomicwrites-1.3.0.drv' failed with exit code 1
cannot build derivation '/nix/store/5x18wwnk4dnxx3wxw00jmzhr6lhrn1an-python3.7-pytest-5.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5x18wwnk4dnxx3wxw00jmzhr6lhrn1an-python3.7-pytest-5.1.0.drv' failed
```
