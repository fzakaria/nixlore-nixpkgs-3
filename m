From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 19:48:05 +0000
Message-ID: <43133.rc211015504@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r211015504
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsignon-glib/default.nix b/pkgs/development/libraries/libgsignon-glib/default.nix
> @@ -0,0 +1,67 @@
> +{ stdenv, fetchFromGitLab, pkgconfig, automake, autoconf, libtool
> +, glib, vala, gobjectIntrospection, gsignond, gettext, check
> +, dbus, python3Packages, glibcLocales, docbook_xml_dtd_43

You should not accept both `pythonPackages` and `python`, it can lead to mismatches.
