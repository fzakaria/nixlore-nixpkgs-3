From: "bobbypriam" <bobbypriam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Sat, 06 Jan 2018 16:24:49 +0000
Message-ID: <23601.c355757630@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-355757630
X-GitHub-Login: bobbypriam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this, and since nix install-script uses multi-user by default, I had to also put `/nix/var/nix/profiles/default/share/man` to `MANPATH` for the `nix-* --help` commands to work (since `$HOME/.nix-profile` symlinks to `/nix/var/nix/profiles/per-user/[username]/profile` by default that does not include mans for nix-env etc.).

macOS Sierra 10.12.6
nix-env (Nix) 1.11.16
