From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 21:53:35 +0000
Message-ID: <41365.c395226216@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-395226216
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is strange to see update helper script in `pkgs/desktop/gnome3` near definitions of packages, while script is used, but itself it is not a package.

Maybe it belongs to `stdenv.lib.gnome3.updateScript` in `lib/gnome3/updateScript.nix`.
Then `gnome3` would not be needed in top level function to some core packages.
