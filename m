From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[bisected]_Locale_broken_with_nixpkgs_on_Fedora_{29?= =?utf-8?q?=E2=80=A631}?=
Date: Tue, 14 Jan 2020 09:11:32 +0000
Message-ID: <60414.c574076322@nixpkgs.nixlore.dev>
In-Reply-To: <60414@nixpkgs.nixlore.dev>
References: <60414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60414#issuecomment-574076322
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating this some more I noticed that in a nix-shell, ``$
LC_ALL=C weechat`` reproduces the issue; ``LC_ALL=C.utf8
weechat`` fixes it. The system locale is ``en_US.utf8``; outside
the shell, running ``locale(1)`` gives no error. Inside the shell
it gets interesting:

    [nix-shell:~]$ locale
    locale: Cannot set LC_CTYPE to default locale: No such file or directory
    locale: Cannot set LC_MESSAGES to default locale: No such file or directory
    locale: Cannot set LC_ALL to default locale: No such file or directory
    LANG=en_US.utf8
    LC_CTYPE="en_US.utf8"
    LC_NUMERIC="en_US.utf8"
    LC_TIME="en_US.utf8"
    [… snip a bunch of LC’s]
    LC_ALL=

I don’t have any of the ``LC_*`` variables set in my environment
and the nix-shell is pure anyways.

Why does the *C.utf8* locale work while the *en_US.utf8* doesn’t?
