From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.fetchDeps: fix fetching in Darwin sandbox
Date: Mon, 28 Dec 2026 16:52:10 +0000
Message-ID: <606006.r6533528781@nixpkgs.nixlore.dev>
In-Reply-To: <606006@nixpkgs.nixlore.dev>
References: <606006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606006#pullrequestreview-6533528781
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this myself when I initially added `herdr-core`/`herdr-desktop`. I'm not the one to decide for zig, but the way the fix is written, I think it's pretty hard to fully understand the keychain conversion snippet without any intricate knowledge of Apple's keychain (database) formats.

Upstream, the issue is tracked here: https://codeberg.org/ziglang/zig/issues/36288 I've been wanting to write a fix but haven't gotten around to it yet.
