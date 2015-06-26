From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing a stdenv as part of the system configuration to avoid bootstrap dependencies
Date: Fri, 26 Jun 2015 07:27:21 +0000
Message-ID: <8504.c115560996@nixpkgs.nixlore.dev>
In-Reply-To: <8504@nixpkgs.nixlore.dev>
References: <8504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8504#issuecomment-115560996
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that #7118 is a good idea but I still think that an easy option to install the stdenv would be useful. Because one may want to have the full stdenv around for actually building stuff. Let me emphasize, it seems that bootstrap versions binutils and gcc are _build dependencies_ of stdenv, but not runtime dependencies (but I'm not sure how deep in the dependency graph they are though). So even if you put gcc and binutils into `environment.systemPackages`, when you try to build something after a GC, the bootstrap versions of gcc and binutils will be built.
