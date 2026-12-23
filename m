From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.2
Date: Wed, 23 Dec 2026 15:50:54 +0000
Message-ID: <584562.c7999024215@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7999024215
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built Ladybird 2026.52.0 on NixOS unstable with Intel Iris Xe and reproduced the Vulkan sandbox issue (also documented in LadybirdBrowser/ladybird#15448).

I reviewed your graphics patch and would be happy to help test it against 2026.52.0.

One additional finding: `GBMAllocation.cpp` still uses `dlopen("libgbm.so.1")`, which fails to resolve in my current build. Have you encountered this issue with your patch?

Thanks for your work on this!
