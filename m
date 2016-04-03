From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt4: build with clang on i686 to fix Skype
Date: Sun, 03 Apr 2016 14:07:04 +0000
Message-ID: <14339.c204982691@nixpkgs.nixlore.dev>
In-Reply-To: <14339@nixpkgs.nixlore.dev>
References: <14339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14339#issuecomment-204982691
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed now 60f07e8e109 that we unintentionally switched to the new C++11-conforming ABI and clang apparently still [doesn't support](https://llvm.org/bugs/show_bug.cgi?id=23529) that one. (I thought the symbol mangling was changed by some standard technique, but the bug seems to contradict that.)
