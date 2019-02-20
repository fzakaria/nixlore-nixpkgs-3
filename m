From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john the ripper segfaults
Date: Wed, 20 Feb 2019 12:28:50 +0000
Message-ID: <55971.c465554353@nixpkgs.nixlore.dev>
In-Reply-To: <55971@nixpkgs.nixlore.dev>
References: <55971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55971#issuecomment-465554353
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like a backward CPU compatibility problem. The Athlon CPU is from 2009 and either `john` or the compiler is using SSE>2 or AVX vector features that your CPU does not support. You could try to add `NIX_CFLAGS="-mno-avx2"` or `NIX_CFLAGS="-march=native"` [1] to the derivation via `overrideAttrs` [2] and see if that works.

[1] https://github.com/magnumripper/JohnTheRipper/blob/bleeding-jumbo/doc/INSTALL
[2] https://nixos.org/nixpkgs/manual/#sec-pkg-overrideAttrs
