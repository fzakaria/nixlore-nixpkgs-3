From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: use clang for C compiler on Darwin
Date: Tue, 28 Apr 2020 17:05:52 +0000
Message-ID: <86223.c620736139@nixpkgs.nixlore.dev>
In-Reply-To: <86223@nixpkgs.nixlore.dev>
References: <86223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86223#issuecomment-620736139
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS doesn't actually officially support static linking, right? I remember it being brittle and them going to some lengths to break building static executables over time.

Not that I object to supporting it, just wondering if it should maybe have some kind of warning on it.

Edit: Ah, I see; these still link to `libSystem`, so they're not really "static executables", just statically linked to their nixpkgs dependencies.
