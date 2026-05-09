From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cleanup: shell initialization
Date: Sat, 09 May 2026 15:46:04 +0000
Message-ID: <31322.c4412907351@nixpkgs.nixlore.dev>
In-Reply-To: <31322@nixpkgs.nixlore.dev>
References: <31322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31322#issuecomment-4412907351
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified 2026-05: the immediate concern is largely addressed. Nix's `profile.d/nix-daemon.{sh,fish}` now share a single `__ETC_PROFILE_NIX_SOURCED` sentinel.

The per-shell SOURCED variables that remain in `nixos/modules/programs/{bash,zsh,fish}.nix` correspond to genuinely distinct shell init phases (bash profile/bashrc/logout, zsh zshenv/zprofile/zshrc, fish general/login/interactive), not duplicates of the same thing. The braindump's POSIX-file + fenv-wrapper approach hasn't been adopted in 8+ years and is unlikely to be an improvement given fish's non-POSIX semantics. Closing as not planned.
