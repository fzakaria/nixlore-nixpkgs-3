From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 17:18:17 +0000
Message-ID: <25838.c302161467@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302161467
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you install `gnome2.gtk` in systemPackages or via `nix-env`, it will get a symlink in `~/.nix-profile/share/themes` or `/run/current-system/sw/share/themes`. Since these directories are also in `XDG_DATA_DIR`, they should be picked up by applications like Chrome. This should at least work for gtk3. I am not 100% sure about gtk2 though.
