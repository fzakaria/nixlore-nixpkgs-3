From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Mon, 27 May 2019 23:14:42 +0000
Message-ID: <60499.c496319013@nixpkgs.nixlore.dev>
In-Reply-To: <60499@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#issuecomment-496319013
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil: Note that this [breaks the build](https://hydra.nixos.org/build/94108652) because the [$out/share/applications](https://github.com/NixOS/nixpkgs/blob/b0a6cca3f51e365e7f5b1f0a08933b4de9bd9332/pkgs/applications/networking/browsers/chromium/default.nix#L109) already exists in the wrapper.

Besides, did anyone test whether this properly works with the default applications semantic, especially for new installs (eg. see https://github.com/NixOS/nixpkgs/issues/4370)? IIRC the desktop entry wasn't properly recognized (eg. without the wrapper) if it is behind a symlink.
