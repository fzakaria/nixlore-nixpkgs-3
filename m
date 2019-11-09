From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sat, 09 Nov 2019 02:59:32 +0000
Message-ID: <73077.c552059309@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552059309
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing this on Ubuntu. (And because of that what I am seeing might be totally unrelated to what you are seeing)

`xdg-open` launches other programs which it finds in `PATH`. Those programs use their own dynamic linker, however `LD_PRELOAD` makes that dynamic linker to load different version of libc (I think) and just segfaults.

I'm not sure that that is the real reason of the issue, because I'm lacking detailed knowledge of how dynamic linker works.
