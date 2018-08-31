From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] some `recurseIntoAttrs` hackery
Date: Fri, 31 Aug 2018 09:43:17 +0000
Message-ID: <45841.c417612127@nixpkgs.nixlore.dev>
In-Reply-To: <45841@nixpkgs.nixlore.dev>
References: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841#issuecomment-417612127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be also approached as a wrapper without touching nixpkgs, though perhaps with a little worse performance &ndash; a function that imports nixpkgs and recursively adds the attribute everywhere (all is lazy, of course).  Something similar is done in `./maintainers/scripts/rebuild-amount.sh` but the aim is different there.
