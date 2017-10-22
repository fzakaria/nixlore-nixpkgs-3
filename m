From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Sun, 22 Oct 2017 11:19:38 +0000
Message-ID: <30670.c338469769@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-338469769
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Ah, then that problem is Linux-specific -- on Linux we dont set `NIX_CXXSTDLIB_*` at all and expect fallback from cc-wrapper to be applied.

EDIT: I mean not because of `default_cxx_stdib_compile` specifically but because on Darwin `libstdcxxHook` is used which sets those variables, so this bug does not manifest.
