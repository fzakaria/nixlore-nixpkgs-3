From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 3.2 -> 3.3
Date: Thu, 27 Feb 2020 11:55:28 +0000
Message-ID: <80405.c591933187@nixpkgs.nixlore.dev>
In-Reply-To: <80405@nixpkgs.nixlore.dev>
References: <80405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80405#issuecomment-591933187
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@titanous @FRidh 
You should really build and statically link all bit-depth variants into a single library, they namespaced the libraries so this could be done.  Their shitty build system just doesn't do it automatically, but has tooling to do it.  Hardcoding a specific bit-depth isn't a good solution.

https://github.com/triton/triton/blob/master/pkgs/all-pkgs/x/x265/default.nix
