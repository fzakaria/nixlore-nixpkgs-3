From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix support for qtbase-setup-hook
Date: Wed, 09 Aug 2017 10:50:00 +0000
Message-ID: <28065.c321221164@nixpkgs.nixlore.dev>
In-Reply-To: <28065@nixpkgs.nixlore.dev>
References: <28065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28065#issuecomment-321221164
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should just add all discovered directories to rpath, without looking at their files. Since this code deals with `.so` files, it affects only Linux, but on Linux `patchelf --shrink-rpath` will strip unneeded directories anyway.
