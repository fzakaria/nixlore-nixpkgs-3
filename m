From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Mon, 22 Oct 2018 16:50:21 +0000
Message-ID: <46020.c431894375@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431894375
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stuff added by `ld-wrapper` is part of `old_rpath`, therefore it will remain in the `new_rpath`:

https://github.com/NixOS/nixpkgs/blob/01fcaf8d29b74fe163d34328b15edbbb828577d6/pkgs/development/tools/build-managers/meson/fix-rpath.patch#L28

The issue occurs even when we remove `fix-rpath.patch` – vanilla meson uses `install_rpath` kwarg as the value of `new_rpath`, which will often be short or empty string, preserving the references to paths added to `ld-wrapper`.

> As such would it make sense to make `ld-wrapper` not add those extras when using meson?

Yes, that sounds sensible to me. Though adding `NIX_DONT_SET_RPATH = true;` only breaks the build.

> I might misunderstand something here, but it seems like it simply adds something that never will be used, but can cause effectively random references to the nix store.

Yes, I do not understand this either. I thought the builder knows not to include gcc into the closure. Though I am not sure how it discerns it, will need to re-read the relevant section of nix-pills.
