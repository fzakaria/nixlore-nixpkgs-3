From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt_unicode: fixes annoying locale mismatch bug
Date: Fri, 28 Sep 2018 09:22:04 +0000
Message-ID: <47457.c425376737@nixpkgs.nixlore.dev>
In-Reply-To: <47457@nixpkgs.nixlore.dev>
References: <47457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47457#issuecomment-425376737
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should make this change. Adding `glibcLocales` increases closure size for `rxvt_unicode-with-plugins` from 122M to 249M. This will need to be fixed in a more general (and lightweight) way, not by adding `glibcLocales` to every package. See ongoing discussion in #38991.
