From: "kmcopper" <kmcopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: 6.7 -> 6.8
Date: Mon, 11 Nov 2019 22:24:46 +0000
Message-ID: <73007.c552644750@nixpkgs.nixlore.dev>
In-Reply-To: <73007@nixpkgs.nixlore.dev>
References: <73007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73007#issuecomment-552644750
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to change enableFeature withJitterEntropy to withFeature as well as enable it by default? This is the default in two other distributions, archlinux and fedora, and shouldn't harm entropy at all, only help it. Otherwise looks good. I tested this on my own branch (https://github.com/c0bw3b/nixpkgs/compare/pkg/rngtools...kmcopper:rng-tools) and it works great. Additionally this will allow rngd to improve entropy on sandybridge systems.

Closure size (with my branch):
`rng-tools-6.7 45981904 -> rng-tools-6.8 46038872`
Tested, compiled, and ran on NixOS in a VM

Entropy Improvement `cat /dev/urandom|rngtest`:
`with: input channel speed: (min=1.693; avg=16.490; max=18.626)Gibits/s`
`w/o: input channel speed: (min=829.282; avg=16685.221; max=19073.486)Mibits/s`
