From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: fix `posix` symlink
Date: Tue, 29 Apr 2014 14:20:40 +0000
Message-ID: <2445.c41681509@nixpkgs.nixlore.dev>
In-Reply-To: <2445@nixpkgs.nixlore.dev>
References: <2445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2445#issuecomment-41681509
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:)

The `posix` and the `right` subdirectories of `zoneinfo` differ in how the handle leap seconds. (`posix` ignores the leap seconds as by POSIX, and `right` have them.)

A distribution could (in theory) choose to provide either of these as the default `zoneinfo`. So, as a user, if you know that you need a particular behavior (eg. POSIX), you can always say: `TZ=posix/America/Los_Angeles`.

Well, that's the theory. In practice, all distributions that I know of ship `posix` as default.
