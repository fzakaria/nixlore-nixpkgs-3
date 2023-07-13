From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netsurf: broken functionality
Date: Thu, 13 Jul 2023 06:02:09 +0000
Message-ID: <54506.c1633601988@nixpkgs.nixlore.dev>
In-Reply-To: <54506@nixpkgs.nixlore.dev>
References: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506#issuecomment-1633601988
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Framebuffer still works. What happened is [newer versions of Clang and GCC have made `-fno-common` as the default](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=85678). `env.NIX_CFLAGS_COMPILE = "-fcommon"` should fix your error.
