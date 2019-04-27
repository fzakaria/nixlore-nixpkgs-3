From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: add libsecret support
Date: Sat, 27 Apr 2019 23:31:41 +0000
Message-ID: <60327.c487327485@nixpkgs.nixlore.dev>
In-Reply-To: <60327@nixpkgs.nixlore.dev>
References: <60327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60327#issuecomment-487327485
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I'm not sure either, when I took the maintainership for `nextcloud-client`, a wrapper was already used for `libgnome-keyring` back then.

`dlopen` will try to find the libraries in `LD_LIBRARY_PATH` first.

> I'm probably missing something right now, but doesn't `libsecret` need to be in `nextcloud-clients`'s rpath to be found?

Yeah, being in `rpath` should work too but it did not seem to work for me. And really, the library does not use any symbols from libsecret other than those it loads at runtime – there is need to link against it. It was introduced in https://github.com/frankosterfeld/qtkeychain/pull/107
