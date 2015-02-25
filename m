From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cuda cannot find cuda headers.
Date: Wed, 25 Feb 2015 13:20:59 +0000
Message-ID: <6562.c75958191@nixpkgs.nixlore.dev>
In-Reply-To: <6562@nixpkgs.nixlore.dev>
References: <6562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6562#issuecomment-75958191
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error occurs because http://hackage.haskell.org/package/cuda/ doesn't specify a dependency on the these system headers / libraries in its cabal file. As a result, the necessary packages aren't included in the build environment. IMHO, this is a bug that should be fixed upstream.

Anyway, I'll commit a work-around for Nix momentarily.
