From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Fri, 28 Oct 2016 16:42:25 +0000
Message-ID: <19950.c256969163@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-256969163
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building against that specific commit is indeed unsuccessful:

```
nix-shell -p gringo -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f42a7068da8956a86a4e71018022222d63cf2b7a.tar.gz
```

however, building against current `nixpkgs-unstable` (de3860229ae1dee77a2e04015e590801befafa25) , which is more recent, works

```
nix-shell -p gringo -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixpkgs-unstable.tar.gz
```

Yet building against master fails again.

Building against the parent of the `scons` change succeeds. `scons` might have broken `gringo`, but why did it build successfully in between then?
