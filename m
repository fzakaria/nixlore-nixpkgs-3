From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed HTTP < 2.5 as they do not build with the current haskell-platform
Date: Mon, 03 Feb 2014 11:29:54 +0000
Message-ID: <1666.c33944141@nixpkgs.nixlore.dev>
In-Reply-To: <1666@nixpkgs.nixlore.dev>
References: <1666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1666#issuecomment-33944141
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1

The idea that `nix-env -qa \*` shows only those packages that can actually be installed is good, but this patch is not the right way to do it. People who mess with `haskellPackages` by way of `override` map need an attribute like `HTTP_4000_0_6` to exist. I also dislike moving `callPackage` into the definition of the various Haskell Platform sets. This makes the code  unnecessarily complex and hard to read. Right now, all different versions of the same package are grouped together, which is much better, IMHO.
