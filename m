From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: adds better CMake support
Date: Mon, 07 Oct 2019 17:26:58 +0000
Message-ID: <70606.r298286052@nixpkgs.nixlore.dev>
In-Reply-To: <70606@nixpkgs.nixlore.dev>
References: <70606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70606#pullrequestreview-298286052
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

At a first impression, I'm afraid I don't think this is something that we should add to nixpkgs itself. This seems like a file that is better suited to go into TBB upstream itself, so that all packages across distros can benefit from it widely, and the maintainers can correctly care for it. We generally try to have Nix built packages maintain "parity" across distros -- adding things like this means there's something we have that others don't, and this invariably will cause some conflicts or user issues later on (for example if some project includes a copy of this file, and we include this one in the default `setupHook`, which would CMake load?) "Principle of least surprise" somewhat applies here.

Futhermore, most people packaging CMake projects have an array of extra `FindXXX.cmake` modules they vendor themselves to handle these things, for various reasons. If upstream doesn't want to accept this kind of maintenance burden, I think the traditional route is for them to copy this file themselves and maintain it. (This file has a copyright date for 2015, so it clearly is from somewhere, like another project?) If that's what the current situation is, and for some reason this `FindTBB` code cannot find the Nix `tbb` package in a Nix build environment, we should fix *that*, not simply include this file into our package.

If this CMake file is widely distributed and in use by tons of other distros (and shipped by them for their packages!) then I'd reconsider this.
