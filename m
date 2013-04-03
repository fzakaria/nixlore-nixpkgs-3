From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recoll-1.18.1
Date: Wed, 03 Apr 2013 22:55:05 +0000
Message-ID: <439.c15870642@nixpkgs.nixlore.dev>
In-Reply-To: <439@nixpkgs.nixlore.dev>
References: <439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439#issuecomment-15870642
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to disable this on darwin by an assert, which makes the tarball job pass that phase `checking pkgs/top-level/all-packages.nix on powerpc-linux`, but then while `checking eval-release.nix` it eats more then 3.5 GB RAM at which point I killed it. Is it normal that the job needs so much memory?

@jcumming: I've got experiences in this. I thought the iconv attribute should be used everywhere where glibc doesn't contain it. If that's true, then the attribute you used seems broken on darwin.
