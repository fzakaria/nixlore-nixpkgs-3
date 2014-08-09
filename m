From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Sat, 09 Aug 2014 09:13:53 +0000
Message-ID: <3465.c51681749@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-51681749
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we could try to fix `gccApple`, which is basically a matter of copying over the changes to the standard GCC to look up the SDK prefix during the build. But the real fix is not to use it (and clang) at all. Right now we have a situation where (say) Emacs has a runtime (!) dependency on 3 different C compilers, which is pretty bad.

(The Emacs thing is kind of interesting - it appears that the Emacs maintainers don't build Emacs with GCC anymore...)
