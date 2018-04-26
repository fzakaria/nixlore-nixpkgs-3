From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 26 Apr 2018 17:12:21 +0000
Message-ID: <38822.c384718579@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-384718579
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erm, I always forget the official binary cache doesn't have a musl toolchain.. yet O:).

Well I don't think it does.  Anyway, if that's a problem you can save some build time using something like:

```console
$ nix build --store $HOME/test-store --option binary-caches https://cache.allvm.org --option trusted-public-keys "gravity.cs.illinois.edu-1:yymmNS/WMf0iTj2NnD0nrVV8cBOXM9ivAkEdO1Lro3U= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" -f ./nixpkgs-staging --arg localSystem '{config="x86_64-unknown-linux-musl";}' netbsd.getent
```

Which I'll note:
* Uses the ALLVM cache and key
* Uses local store so you don't have to root-level trust me/my builders
* As written expects your nixpkgs branch to be in `./nixpkgs-staging`--this very likely won't be right :).
