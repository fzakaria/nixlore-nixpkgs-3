From: "reckbo" <reckbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefixed nix install: can't find glibc
Date: Fri, 08 Jul 2016 06:34:08 +0000
Message-ID: <16769.c231285998@nixpkgs.nixlore.dev>
In-Reply-To: <16769@nixpkgs.nixlore.dev>
References: <16769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16769#issuecomment-231285998
X-GitHub-Login: reckbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsetting LD_LIBRARY_PATH fixes this issue.  See also NixOS/nixpkgs#327854.  

And as per @vcunat's comment in NixOS/nixpkgs#327854, I confirmed that the system ldd will show that the nix binaries rely on `.so` files in system paths such as /lib64/, but using the ldd in the nix store will show the real paths used during runtime, all which point to the nix store.
