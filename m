From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-new: fix wrong xdvi md5.run
Date: Sat, 13 Aug 2016 18:03:03 +0000
Message-ID: <17347.c239633668@nixpkgs.nixlore.dev>
In-Reply-To: <17347@nixpkgs.nixlore.dev>
References: <17347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17347#issuecomment-239633668
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, you are right, these packets are already in any scheme. It seems I used old version of `texlive-new`, where all mktex\* were unavalable.
I found out that `mktextfm` command is presented in `scheme-full` but does not work. See #17717. But `xdvi` can be completely replaced by `metafont` for font generation purposes.
