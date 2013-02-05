From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot download atlas3.9.67.tar.bz2 from any mirror
Date: Tue, 05 Feb 2013 01:32:52 +0000
Message-ID: <297.c13110321@nixpkgs.nixlore.dev>
In-Reply-To: <297@nixpkgs.nixlore.dev>
References: <297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297#issuecomment-13110321
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the real problem is deeper. From what I just found out, atlas wants to do machine-specific optimization in build time, which doesn't go very well with our build system -- _purity_, optimization for the builder and not the runner, etc. Now the upstream even forces the builder to switch CPU governor. They took out the option and, sincerely, it seems that using atlas in nixpkgs isn't a good thing (at least in hydra-built default versions of packages).

I see no quick solution to this, just switching to other implementations doesn't help because of some hard-coding in the expressions, perhaps someone will fix it in future...
