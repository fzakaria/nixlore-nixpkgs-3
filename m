From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 28 Nov 2018 01:36:22 +0000
Message-ID: <50881.c442285065@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-442285065
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe a note on pkgconfig should be added somewhere. If pkgconfig is used just for compiling (ie autoconf), it should go into nativeBuildInputs. On the other hand, if it is a library which generates .pc, than it should go into propagatedNativeBuildInputs because there will be a ref to pkgconfig.

I don't think it's worth propagating pkgconfig. There are multiple ways to resolve libraries, so just because a package supports pkgconfig, doesn't mean it won't also support .cmake or plain old LDFLAGS.
