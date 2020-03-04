From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Wed, 04 Mar 2020 23:14:59 +0000
Message-ID: <58606.c594922815@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-594922815
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experimenting with this today, and came up a with a different version of this change that I think is somewhat cleaner: https://github.com/lopsided98/nixpkgs/commit/e1831ebea3bcb415800a74fe458f802e63549e1c It installs the libraries into `$lib/$targetConfig/lib` instead of `$lib/lib`. I tested building `pkgsCross.aarch64-multiplatform.hello` and `pkgsCross.armv7l-hf-multiplatform.hello`.
