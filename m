From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cuda cannot find cuda headers.
Date: Fri, 29 Dec 2017 19:23:41 +0000
Message-ID: <6562.c354489569@nixpkgs.nixlore.dev>
In-Reply-To: <6562@nixpkgs.nixlore.dev>
References: <6562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6562#issuecomment-354489569
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can [cabal2nix] automatically create the right nix file for a package if its cabal file lists the c libs? 

Yes. The cuda package is a special case, unfortunately, because the system headers live in a non-standard location, so the generated Nix file needs special patching regardless.
