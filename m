From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client-2.4.1 fails to build: Unknown CMake command "qt5_use_modules".
Date: Thu, 05 Jul 2018 00:23:38 +0000
Message-ID: <43025.c402575527@nixpkgs.nixlore.dev>
In-Reply-To: <43025@nixpkgs.nixlore.dev>
References: <43025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43025#issuecomment-402575527
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion I experienced this with `nextcloud-client` too.

This is due to `qt5_use_modules` being deprecated in QT 5.11.

Discussion (and patches) here: https://github.com/nextcloud/desktop/issues/235

In the meantime, I'm just building it from master: https://github.com/eqyiel/dotfiles/blob/master/nix/.config/nixpkgs/packages/nextcloud-client/default.nix
