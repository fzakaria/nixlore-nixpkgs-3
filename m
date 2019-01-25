From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Fri, 25 Jan 2019 13:49:13 +0000
Message-ID: <24697.c457578179@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-457578179
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's difficult though. What should happen if you use a nix-built `clang` in a `nix-shell` on Ubuntu?

It may be desirable that it _can_ pick up libraries from `/usr/lib` in general (so you can use it like a normal `clang` on Ubuntu), but when in a `nix-shell`, it'll probably be undesirable that it picks those up instead of libraries you provide in your `nix-shell`. To get reliable, desired behaviour, you'd have to sandbox the `nix-shell` too.

That's why I'd argue these tools work best in "no-baked-in-paths" mode. `lld` already follows this concept already apparently.
