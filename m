From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase, keybase-gui, kbfs: 4.6.0 -> 4.7.2, added dependencies
Date: Wed, 23 Oct 2019 22:00:45 +0000
Message-ID: <71287.c545654401@nixpkgs.nixlore.dev>
In-Reply-To: <71287@nixpkgs.nixlore.dev>
References: <71287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71287#issuecomment-545654401
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well what I meant by this was, if the program needs executables from fuse to be present at runtime like
```
result/bin
├── fusermount
├── mount.fuse
└── ulockmgr_server
```

they won't be there even if they're added to `buildInputs`. They'll just be in `PATH` during the build.

Nix doesn't really manage things in this way, though perhaps it should/could. 
So what usually has to be done is substitute the calls to any of those executables with a hardcoded path within the nix store. Here's a precise example of what I usually request people to perform 
* https://github.com/NixOS/nixpkgs/pull/70512#pullrequestreview-297842523

Though I believe this approach would be rather difficult if they were to switch to go modules, or not vendor things.

---

There also seems to be some assumptions going for macos
* https://github.com/keybase/client/blob/master/go/vendor/bazil.org/fuse/options.go#L279-L293

Now if nix was sandboxed these wouldn't work because they're on the host system, but I believe with macos it would be on the safe side to just rely on these being present outside of nix.
