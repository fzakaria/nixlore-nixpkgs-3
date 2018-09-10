From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: don't use jemalloc w/musl
Date: Mon, 10 Sep 2018 14:45:11 +0000
Message-ID: <46450.c419939282@nixpkgs.nixlore.dev>
In-Reply-To: <46450@nixpkgs.nixlore.dev>
References: <46450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419939282
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick follow-up in terms of Nixpkgs and jemalloc+musl:

* jemalloc 4.5.0 seems to work w/musl 1.1.20 (and 1.1.19)
* jemalloc 5.x does not work with musl 1.1.20 but seems to work with musl 1.1.19
* spidermonkey52 doesn't build against 1.1.20 or 1.1.19 as-is (sys/sysctl.h issue).

Where by jemalloc "working" I mean "jemalloc tests pass".
