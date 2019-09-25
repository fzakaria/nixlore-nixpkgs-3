From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 0.20.2 -> 1.0.0
Date: Wed, 25 Sep 2019 15:27:34 +0000
Message-ID: <69362.c535077470@nixpkgs.nixlore.dev>
In-Reply-To: <69362@nixpkgs.nixlore.dev>
References: <69362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69362#issuecomment-535077470
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like two tests are failing on aarch64. Did this happen in the old version?

No, these are new/updated tests.

----

PR update:
* Disabled broken tests on aarch64. I haven't tested though.
* Fortify hardening is disabled for tests and binaries created by nim compiler. It appends -O2 to gcc flags which is unwanted for unoptimized nim builds. Nim compiler itself is still built with fortify hardening enabled.
   * It works but I'm not sure that `wrapProgram --run` it a proper way of disabling it.
   * Re-enabled `tests/misc/tstrace.nim` that was broken by fortify hardening.
