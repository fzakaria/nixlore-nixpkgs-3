From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LaTeX cards in Anki render blank
Date: Sun, 07 Apr 2019 17:39:49 +0000
Message-ID: <59091.c480613234@nixpkgs.nixlore.dev>
In-Reply-To: <59091@nixpkgs.nixlore.dev>
References: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091#issuecomment-480613234
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem seems to lie in the behavior of `dvipng`. Try running `dvipng` on a hello world example. It can't find the `cmr12` fonts on the system.

Could you provide steps to reproduce?

> I tried running `sudo updmap -user`

updmap should not work out of the box because we don't provide a configuration file for it (#58220). Also "updmap -user" is an antipattern in latex configuration. User maps will take precedence over system ones and will need manual regeneration on texlive updates.
