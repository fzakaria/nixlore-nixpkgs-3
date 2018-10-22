From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Mon, 22 Oct 2018 15:52:00 +0000
Message-ID: <46020.c431876045@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431876045
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so it's the interaction between `ld-wrapper` and meson that's the main problem? (and for some reason strip doesn't fix it up).

The stuff that's added by `ld-wrapper` will never be used as meson writes `new_rpath`  and terminates it with `\0` making anything beyond irrelevant apart from things like nixpkgs reference «counting» or `rodata`.

As such would it make sense to make `ld-wrapper` not add those extras when using meson? I might misunderstand something here, but it seems like it simply adds something that never will be used, but can cause effectively random references to the nix store.
