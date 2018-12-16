From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] nextcloud-client: 2.3.3 -> 2.5.1
Date: Sun, 16 Dec 2018 12:23:20 +0000
Message-ID: <52355.rc241978408@nixpkgs.nixlore.dev>
In-Reply-To: <52355.patch.893cf309d1c8@nixpkgs.nixlore.dev>
References: <52355@nixpkgs.nixlore.dev> <52355.patch.893cf309d1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52355#discussion_r241978408
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -1,54 +1,45 @@
>  { stdenv, fetchgit, cmake, pkgconfig, qtbase, qtwebkit, qtkeychain, qttools, sqlite
> -, inotify-tools, withGnomeKeyring ? false, makeWrapper, libgnome-keyring }:
> +, inotify-tools, makeWrapper, libgnome-keyring, openssl_1_1, pcre, qtwebengine

the attribute `openssl_1_1` doesn't exist on the 18.09 branch. I fixed it on my 18.09 tracking branch (where I did the cherry-pick some time ago to use Nextcloud-client 2.5 on my machine) with the following patch: https://github.com/Ma27/nixpkgs/commit/14a839b00423f35a4d63388fad82aac1e0f72be4
