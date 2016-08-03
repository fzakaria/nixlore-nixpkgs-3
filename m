From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-new: fix wrong xdvi md5.run
Date: Wed, 03 Aug 2016 17:31:18 +0000
Message-ID: <17347.c237308077@nixpkgs.nixlore.dev>
In-Reply-To: <17347@nixpkgs.nixlore.dev>
References: <17347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17347#issuecomment-237308077
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `xdvi` because commands like `mktexmf`, `mktexfmt`, `mktextfm` are unavailable from `scheme-full` or `scheme-gust`. Recently I removed `~/.texlive2014/` folder to clear font cache and noticed that I couldn't generate font because there is no `mktexmf` tool in `texlive-new` from `scheme-full`. I found that such commands are available from `xdvi`, but it has wrong md5 check sum. I don't know, may be `xdvi` was broken from the beginning.
