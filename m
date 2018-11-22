From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Thu, 22 Nov 2018 22:52:54 +0000
Message-ID: <50881.c441130771@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-441130771
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe a note on pkgconfig should be added somewhere. If pkgconfig is used just for compiling (ie autoconf), it should go into nativeBuildInputs. On the other hand, if it is a library which generates .pc, than it should go into propagatedNativeBuildInputs because there will be a ref to pkgconfig.
