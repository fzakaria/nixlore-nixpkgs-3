From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.pandoc fails due to broken dependencies
Date: Wed, 25 Mar 2015 19:39:48 +0000
Message-ID: <6979.c86187562@nixpkgs.nixlore.dev>
In-Reply-To: <6979@nixpkgs.nixlore.dev>
References: <6979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6979#issuecomment-86187562
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thread starting with http://lists.science.uu.nl/pipermail/nix-dev/2015-March/016588.html has answers. The short version is: you've hit a bug in GHC and you'll have to garbage collect your compiler and everything that depends on it, then re-download it from Hydra from scratch.
