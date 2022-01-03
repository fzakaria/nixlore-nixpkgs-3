From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shoule NIX_ENFORCE_PURITY really silently drop ld arguments?
Date: Mon, 03 Jan 2022 05:25:28 +0000
Message-ID: <24660.c1003879079@nixpkgs.nixlore.dev>
In-Reply-To: <24660@nixpkgs.nixlore.dev>
References: <24660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24660#issuecomment-1003879079
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also relevant for the gcc wrapper.

A loud warning would definitely be very useful here. Not because everyone would see it - but because you would find it if you are looking for the reason your build failed. And that also shouldn't break anything.

I was trying to use gcc in an impure way inside the shellHook of pkgs.mkShell, and spent an hour confused about why the compiler couldn't find the include files I tried to pass it.

Turns out `NIX_ENFORCE_PURITY` was set during the invocation of shellHook, but unset directly after the invocation of shellHook, meaning compilation worked as long as I ran it manually inside nix-shell, but not if I put it inside of the shellHook.
