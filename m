From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samsung cups drivers fail to build due tu cups/gcc package changes (multiple outputs)
Date: Thu, 14 Jul 2016 13:47:52 +0000
Message-ID: <16238.c232670261@nixpkgs.nixlore.dev>
In-Reply-To: <16238@nixpkgs.nixlore.dev>
References: <16238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16238#issuecomment-232670261
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx: Sure thing, have a look at https://github.com/jokogr/nixpkgs/commit/c41e771a388dca6cb5f15edab2fd36fd6f96c8a8
- Mostly I try to clean up `my_patchelf`
- I add a symlink for `libstdc++.so.6`
- I add a symlink for `gs` (ghostscript) (@spinus: you might want to add this, as well)

With this setup my Samsung M2875FD network printer works properly and `smfpnetdiscovery` detects it as a scanner, too. I still have to check sane, though, it's in my backlog.
