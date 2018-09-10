From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: don't use jemalloc w/musl
Date: Mon, 10 Sep 2018 14:17:46 +0000
Message-ID: <46450.c419929019@nixpkgs.nixlore.dev>
In-Reply-To: <46450@nixpkgs.nixlore.dev>
References: <46450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419929019
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill Since 1.1.20 is already merged, would you revert this if it is not necessary? (Actually older musls can be used with external allocators as long as they are built without the internal one.)

Of course! Looking into it briefly I'm not optimistic about jemalloc-- having trouble getting the test-suite (for the jemalloc package itself, not the one vendored in mozjs) to not crash w/musl on versions 5.0.1 (our default), 5.1.0 (latest), or the current 'dev' branch code.  That said, various musl-based distributions package it so maybe it's worth looking into further.

FWIW the build failure was due to attempting to include 'sys/sysctl.h' which doesn't exist w/musl.
