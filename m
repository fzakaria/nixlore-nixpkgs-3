From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgraded MinGW-W64 to stable version 5.0.3
Date: Tue, 18 Apr 2017 14:37:17 +0000
Message-ID: <24985.c294865117@nixpkgs.nixlore.dev>
In-Reply-To: <24985@nixpkgs.nixlore.dev>
References: <24985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24985#issuecomment-294865117
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `--enable-secure-api` is necessary to compile some programs.

Thanks for the tip about `enable-idl`, I'll use that in my work too.

MSYS2, a project that relies heavily on mingw-w64, usually just [builds](https://github.com/Alexpux/MINGW-packages/blob/master/mingw-w64-headers-git/PKGBUILD) from the latest Git version, and I find that to be convenient too because mingw-w64 can take a long time between releases and most of the commits to it are pretty straightforward bug fixes.  The upstream project is also pretty fast at accepting patches when I send them.  So I would prefer to use git, but I suppose it also works to do it this way and just patch it as needed in nixpkgs.
