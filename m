From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: fix tarball on Darwin
Date: Sat, 26 Sep 2015 07:33:51 +0000
Message-ID: <10069.c143406676@nixpkgs.nixlore.dev>
In-Reply-To: <10069@nixpkgs.nixlore.dev>
References: <10069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10069#issuecomment-143406676
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I fixed the tarball without changing `glibcLocales` semantics.

I really do dislike the fact that even if one specifies `meta.platforms = platforms.linux`, the `tarball` does try to evaluate the package build phases on `darwin`. IMO that should be changed.
