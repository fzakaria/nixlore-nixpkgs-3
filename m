From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Boost cross compilation fixes
Date: Sun, 24 Jun 2018 04:12:35 +0000
Message-ID: <42476.c399727580@nixpkgs.nixlore.dev>
In-Reply-To: <42476@nixpkgs.nixlore.dev>
References: <42476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42476#issuecomment-399727580
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heart: 

Thanks! Kicking off builds to test overnight but LGTM!

And yes the __stack_chk_guard (err whatever it is) is definitely related to stack-protector hardening, it's provided by the stack protector runtime--which is sometimes built/provided by gcc and sometimes by libc.  No clue how that's done with mingw :).
