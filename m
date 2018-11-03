From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] release-lib: Cache cross nixpkgs evals too, and other fixes
Date: Sat, 03 Nov 2018 15:57:57 +0000
Message-ID: <49565.c435598574@nixpkgs.nixlore.dev>
In-Reply-To: <49565@nixpkgs.nixlore.dev>
References: <49565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49565#issuecomment-435598574
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I thought I tested everything with `release.nix` and `release-cross.nix`. what we actually want is:
```
pkgsFor = pkgsForCross null;
```
Which will allow for slightly better caching. I'll fix.
