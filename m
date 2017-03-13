From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshguard + service: init at 2.0.0
Date: Mon, 13 Mar 2017 22:43:12 +0000
Message-ID: <23697.c286266821@nixpkgs.nixlore.dev>
In-Reply-To: <23697@nixpkgs.nixlore.dev>
References: <23697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23697#issuecomment-286266821
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the safe course to target the package at Linux platforms only. It could still be enhanced for other platforms later on.

Now on your `sshguard` derivation : you started your package with 1.7.1 version in mind but you are now fetching the source of the newly released 2.0.0 :)

Either you stick to v1.7.1 and your fetching should be something like 
```Nix
src = fetchurl {
  url = "mirror://sourceforge/sshguard/sshguard-${version}.tar.gz";
  sha256 = "...";
}
```

... or you try to build the v2.0.0 [[release note](https://www.sshguard.net/litenewz/feeds/14)]
1. you wouldn't need the `configureFlags` anymore because v2.0.0 "_build and install all backend scripts by default_"
2. but v2.0.0 also "_requires a configuration file to start_" so it would force you to rework your service module
