From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Wed, 09 Jul 2014 05:37:52 +0000
Message-ID: <3053.c48431930@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-48431930
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am noticing the same thing on an Ubuntu host, `[[ -n $foo -a -x $foo]]` fails but `[[ -n $foo && -x $foo]]` works. 

I don't understand how this can happen but the latter version reads nicely. In fact, I couldn't find -a in the manpage.
