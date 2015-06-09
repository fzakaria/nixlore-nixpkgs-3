From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Tue, 09 Jun 2015 12:51:58 +0000
Message-ID: <8204.c110347449@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110347449
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is just that I got bitten repeatedly when trying to run what seemed like a perfectly innocent expression in #8013. I'd type `nix-build -A tests.ec2 release.nix` and think it was doing the right thing, but deep within my import expression someone imported `<nixpkgs/...>` and was calling my system `nixpkgs` rather than the directory I was running in.
