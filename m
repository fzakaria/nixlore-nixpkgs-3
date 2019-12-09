From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.astropy-healpix: 0.4 -> 0.5
Date: Mon, 09 Dec 2019 11:30:12 +0000
Message-ID: <75327.c563194419@nixpkgs.nixlore.dev>
In-Reply-To: <75327@nixpkgs.nixlore.dev>
References: <75327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75327#issuecomment-563194419
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review pr` succeeds on Debian:

```
5 package were build:
python37Packages.aplpy python37Packages.astropy-healpix python37Packages.reproject python38Packages.astropy-healpix python38Packages.reproject
```

On macos, it gives the following error:

```
1 package failed to build:
python37Packages.aplpy

4 package were built:
python37Packages.astropy-healpix python37Packages.reproject python38Packages.astropy-healpix python38Packages.reproject
```

The failure isn't related to this update but to another dependency of `aplpy`, `python37-docker`, that fails to build:

```
builder for '/nix/store/320aynm8i2bnks3ijcyhv69x6k9bcvbf-python3.7-docker-4.1.0.drv' failed with exit code 1; last 10 log lines:
          self.addCleanup(shutil.rmtree, base)
          for d in ['foo', 'bar']:
              os.makedirs(os.path.join(base, d))
          sock = socket.socket(socket.AF_UNIX)
          self.addCleanup(sock.close)
  >       sock.bind(os.path.join(base, 'test.sock'))
  E       OSError: AF_UNIX path too long
``` 

I would rather wait for this failure to be fixed before merging this PR.
