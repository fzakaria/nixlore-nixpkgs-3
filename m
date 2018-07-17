From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Tue, 17 Jul 2018 21:53:48 +0000
Message-ID: <43692.rc203193868@nixpkgs.nixlore.dev>
In-Reply-To: <43692.rc203177652@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev> <43692.rc203177652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#discussion_r203193868
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, gettext, poppler_qt5, qt5 , pkgconfig }:
> +{ stdenv, fetchFromGitHub, gettext, poppler, qt5 , pkgconfig }:

~~But `poppler` artribute should be the glib variant, not the qt one.~~ Edit: Oh, you mean `libsForQt5.callPackage ../applications/graphics/ktikz { }`
