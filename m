From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Qt 5: revert 5.9.2; remove build temporary directory
Date: Sat, 11 Nov 2017 17:31:24 +0000
Message-ID: <31357.c343680555@nixpkgs.nixlore.dev>
In-Reply-To: <31357@nixpkgs.nixlore.dev>
References: <31357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31357#issuecomment-343680555
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this *does* break qt5 on darwin.
Changes so far to get it to build:

- [erroneous -inotify configure flag](https://github.com/NixOS/nixpkgs/pull/31357/files#diff-cf9da652b842471fbbddf1128acc6085R311)
- [erroneous -gtk configure flag](https://github.com/NixOS/nixpkgs/pull/31357/files#diff-cf9da652b842471fbbddf1128acc6085R310)
- [this patch](https://github.com/NixOS/nixpkgs/pull/31357/files#diff-13de2373b99946518ed7041bfd846e40L32)
