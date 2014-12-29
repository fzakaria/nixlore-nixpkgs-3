From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: 2.6.2 -> 2.6.4
Date: Mon, 29 Dec 2014 17:12:01 +0000
Message-ID: <5501.c68276429@nixpkgs.nixlore.dev>
In-Reply-To: <5501@nixpkgs.nixlore.dev>
References: <5501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5501#issuecomment-68276429
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run `nixos-version`. The last bit of that dotted triple is the SHA hash of the Nixpkgs version for which binaries are available:

```
$ nixos-version 
15.05pre54730.cbe467e (Caterpillar)
```

Now run `git reset --hard cbe467e` in your Nixpkgs repository to get to that revision. Cherry-pick your modification, and run `nix-build` to verify that it builds.

If you modify relative to `master`, you may end up building a lot of stuff that Hydra hasn't built yet. It's fine to do that, it just takes longer. The option `--option extra-binary-caches http://hydra.nixos.org` sometimes helps to reduce the workload.
