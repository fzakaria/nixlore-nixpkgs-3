From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Fri, 02 Mar 2018 15:14:33 +0000
Message-ID: <29441.c369948058@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-369948058
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Status?

It works, I like it, I use it. But the leaky `read` concern is an actual
concern which never happens to me, because my machine is just too fast
for those two comparisons to have enough time to realistically skip a
character, but it could happen.

If somebody tests my changes to work with an actual Yubikey

- I can just disable the echoing of characters to the terminal for
  the whole of that `while true`, if you are not uber-paranoid about
  busybox leaving your passphrase in memory, it would totally work as
  expected (and if you are, you should have enabled memory poisoning
  anyway),

- or I can replace the `read` with a tiny C util to satisfy even the
  uber-paranoid.
