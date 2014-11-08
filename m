From: "Debilski" <Debilski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 7.8.3 from nixpkgs emits readlink and compiler warnings on OS X 10.9.4
Date: Sat, 08 Nov 2014 00:04:52 +0000
Message-ID: <3641.c62233754@nixpkgs.nixlore.dev>
In-Reply-To: <3641@nixpkgs.nixlore.dev>
References: <3641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3641#issuecomment-62233754
X-GitHub-Login: Debilski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not get those warnings with coreutils installed but of course, then the GNU readlink is also installed globally. I guess it would be better, if coreutils were a silent dependency of, for example, ghc-wrapper (https://github.com/NixOS/nixpkgs/blob/15bb4c20e614ed6835c59c7c9101ee59eacbe473/pkgs/development/compilers/ghc/wrapper.nix#L39) (if this is possible with nixpks).

I guess there are also quite a few Darwin users who gladly install coreutils with homebrew by default, so I would not expect everyone to have this problem.
