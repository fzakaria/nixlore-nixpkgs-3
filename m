From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sun, 04 May 2014 11:27:11 +0000
Message-ID: <2488.c42130686@nixpkgs.nixlore.dev>
In-Reply-To: <2488@nixpkgs.nixlore.dev>
References: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488#issuecomment-42130686
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to http://stackoverflow.com/questions/4513799/how-to-set-the-runtime-path-rpath-of-an-executable-with-gcc-under-mac-osx, Darwin uses `@rpath`. Duh! Could you please verify whether changing that flag in `pkgs/build-support/cabal/default.nix` accordingly has a positive effect?
