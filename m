From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: init at 3.7.0b1
Date: Sat, 02 Jun 2018 17:37:52 +0000
Message-ID: <34231.c394104123@nixpkgs.nixlore.dev>
In-Reply-To: <34231@nixpkgs.nixlore.dev>
References: <34231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34231#issuecomment-394104123
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would not this still need C.UTF-8 locale? #20192

https://docs.python.org/3.7/whatsnew/3.7.html#pep-540-forced-utf-8-runtime-mode

> When in UTF-8 mode, CPython ignores the locale settings, and uses the UTF-8 encoding by default. The error handlers for sys.stdin and sys.stdout streams are set to surrogateescape.
>
> The forced UTF-8 mode can be used to change the text handling behavior in an embedded Python interpreter without changing the locale settings of an embedding application.
>
> The UTF-8 mode is enabled by default when the locale is “C”. See PEP 538: Legacy C Locale Coercion for details.

So, yes. While your workstation typically has a UTF locale configured, this is or may not be the case on say servers or inside services (using `C`).
