From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Wed, 06 Jun 2018 22:00:59 +0000
Message-ID: <41365.c395228146@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-395228146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I did not express clearly. Qualified names should be used instead of `with` statement, except in localized situations (e.g. `meta` attribute). `majorMinor` has fully qualified name `stdenv.lib.versions.majorMinor`, GNOME’s `updateScript` has `gnome3.updateScript`.

GNOME’s update script is in `gnome3` package set because the scripts are only relevant to gnome packages. Again this is the locality principle.
