From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Mon, 17 Jul 2017 08:14:11 +0000
Message-ID: <27006.c315692008@nixpkgs.nixlore.dev>
In-Reply-To: <27006@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#issuecomment-315692008
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can somebody tell my why travis complains about wrong platform on Darwin even though I explicitly set platforms to linux only? https://travis-ci.org/NixOS/nixpkgs/jobs/254011342#L1544

You set `platforms` correct, but `callPackage_i686` assumes an `i686` Linux system. See line 30 in `all-packages.nix`
```
callPackage_i686 = pkgsi686Linux.callPackage;
```
You can ignore this error because its expected behavior.
