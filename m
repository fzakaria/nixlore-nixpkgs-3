From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc-2.9.1.1 build failing on nixpkgs-unstable
Date: Fri, 17 Jan 2020 10:04:51 +0000
Message-ID: <77869.c575559566@nixpkgs.nixlore.dev>
In-Reply-To: <77869@nixpkgs.nixlore.dev>
References: <77869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77869#issuecomment-575559566
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the packages in the latest LTS also get packages generated if they have a more recent release on hackage.  This is the case for pandoc here.

These types of packages often don't compile.

See this explanation for more details: https://discourse.nixos.org/t/haskellpackages-stm-containers-fails-to-build/5416/4

You're welcome to send a PR fixing it, but it'll very likely get broken again soon in the future.  In general, you should probably either use an overlay and fixup these types of things yourself, or just use the normal `haskellPackages.pandoc`.
