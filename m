From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Mon, 10 Sep 2018 08:52:27 +0000
Message-ID: <38991.c419837886@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419837886
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping the most problematic packages might help in future, and the closure price might be OK if they have a large closure anyway.  The hard-coding in glibc is possible, but (1) if you do it locally, you will essentially use no binaries from cache.nixos.org and have to rebuild everything, or (2) we might choose that everyone will always get it into the closure.  (Having every package twice on Hydra because of this isn't realistic.)
