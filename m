From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Thu, 24 Aug 2017 09:10:23 +0000
Message-ID: <28464.c324579288@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324579288
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't realize it's involved in stdenv bootstrap; the standard overriding might not work there, I'm not sure.

Actually, ATM the libsigsegv usage in the bootstrap seems useless, as it's only used in gawk which for some reason loses the reference and therefore would most likely be unable to use the library.  After 8137a8cb738, neither stdenv nor nix will depend on libsigsegv (not even transitively).
