From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: libgcc_s.so.1 must be installed for pthread_cancel to work
Date: Sat, 08 Jun 2013 22:09:46 +0000
Message-ID: <542.c19156988@nixpkgs.nixlore.dev>
In-Reply-To: <542@nixpkgs.nixlore.dev>
References: <542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542#issuecomment-19156988
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LD_LIBRARY_PATH= /nix/store/...-gcc-4.6.3/lib wine whatever is the workaround for now. I have checked wine and it does contain this path in RPATH. Grepping strace for wine binaries shows wine, wineserver and wine-preloader. wineserver also has the necesary RPATH, while wine-preloader is statically-compiled, probably against libpthread which ld_opens the gcc lib.
