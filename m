From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Tue, 31 May 2016 20:54:17 +0000
Message-ID: <15881.c222817220@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222817220
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that was quite fast:
```
% git bisect bad                                                                                                                                                              1 ↵
8ec5adc953d6bbabbe62d7f7229f146202704e53 is the first bad commit
commit 8ec5adc953d6bbabbe62d7f7229f146202704e53
Author: Thomas Tuegel <ttuegel@gmail.com>
Date:   Tue May 31 06:26:22 2016 -0500

    cmake: use supplied RPATH instead of guessing

:040000 040000 36e81d49e69346b85d93fd6a52ef6360d867799a d1e951abc34cc48685109cd656d9d183909a6b1a M  pkgs
```
