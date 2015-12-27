From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix a fetchgit problem
Date: Sun, 27 Dec 2015 11:38:54 +0000
Message-ID: <11975.c167402879@nixpkgs.nixlore.dev>
In-Reply-To: <11975@nixpkgs.nixlore.dev>
References: <11975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11975#issuecomment-167402879
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to contribute a package that called `ostinato`, but I met some trouble.

``` nix
src = fetchgit {
  url = "https://github.com/pstavirs/ostinato.git";
  rev = "414d89860de0987843295d149bcabeac7c6fd9e5";
  sha256 = "9c667844d2ef983e51f9dfbba3c41daf06ee66825ffbbf57cb434d9daf0c9acc";
};
```

When I tried to get source code through github, the error messages was appeared:

``` text
these derivations will be built:
  /nix/store/bir9aak05ifngs4spr586in3grp97q0m-ostinato-414d898.drv
  /nix/store/hj28sxs5202v4fdgqj7i49h21xbaawx6-ostinato-2015-12-24.drv
building path(s) ‘/nix/store/g2cv38xkz9wd3c1g3pp5wm6rdad8rq9q-ostinato-414d898’
exporting https://github.com/pstavirs/ostinato.git (rev 414d89860de0987843295d149bcabeac7c6fd9e5) into /nix/store/g2cv38xkz9wd3c1g3pp5wm6rdad8rq9q-ostinato-414d898
Initialized empty Git repository in /nix/store/g2cv38xkz9wd3c1g3pp5wm6rdad8rq9q-ostinato-414d898/.git/
remote: Counting objects: 405, done.
remote: Compressing objects: 100% (311/311), done.
remote: Total 405 (delta 189), reused 236 (delta 91), pack-reused 0
Receiving objects: 100% (405/405), 438.35 KiB | 324.00 KiB/s, done.
Resolving deltas: 100% (189/189), done.
From https://github.com/pstavirs/ostinato
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
git revision is 414d89860de0987843295d149bcabeac7c6fd9e5
git human-readable version is -- none --
Commit date is 2015-12-24 14:16:35 +0530
removing `.git'...
output path ‘/nix/store/g2cv38xkz9wd3c1g3pp5wm6rdad8rq9q-ostinato-414d898’ should have r:sha256 hash ‘1k4s1jprska3rdbvzyszh9kfw1mg3p2a7fyzz58kx67gs927hrlw’, instead has ‘0hb78bq51r93p0yr4l1z5xlf1i666v5pa3zkdj7jmpb879kj05dx’
cannot build derivation ‘/nix/store/hj28sxs5202v4fdgqj7i49h21xbaawx6-ostinato-2015-12-24.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hj28sxs5202v4fdgqj7i49h21xbaawx6-ostinato-2015-12-24.drv’ failed
```

Do you have any idea?
