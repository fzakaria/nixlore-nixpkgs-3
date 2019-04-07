From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Sun, 07 Apr 2019 04:43:46 +0000
Message-ID: <59091.c480558877@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480558877
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to lie in the behavior of `dvipng`. Try running `dvipng` on a hello world example. It can't find the `cmr12` fonts on the system. I tried running `sudo updmap -user` and also installing `cm_unicode`, `latinmodern-math`, and `bakoma_ttf` system-wide.
