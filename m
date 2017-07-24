From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 24 Jul 2017 12:11:55 +0000
Message-ID: <27427.c317402995@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317402995
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reverted

Yay! Thanks!

> I wouldn't be opposed to \0 as a deliminator. My reasoning for '\n'-deliminated was that, as we don't support arbitrary path, it is both easiest to read as a human, and easiest to work with in lousy scripting languages.

GNU tools support `-z` and similar options for millennia.

E.g. I regularly do something like
`find . -iname '*.jpg' -print0 | sort -zR | head -zn 1 | xargs -0 -I{} qiv -if {}`
in directories with some crazy filenames and it just works (this shows a
random jpg with qiv).

> The only thing I have to say is: if we are going to use something weird (i.e. not `\n` and not ` `) then we should use one of the [ASCII delimiter characters](https://en.wikipedia.org/wiki/C0_and_C1_control_codes#Field_separators).

Should not. Any char except '\0' and '/' can be in a file system name as
per [POSIX 1003.1-2001](http://pubs.opengroup.org/onlinepubs/007904875/basedefs/xbd_chap03.html#tag_03_169).
