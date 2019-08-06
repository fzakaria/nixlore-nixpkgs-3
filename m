From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Flatpak updates
Date: Tue, 06 Aug 2019 21:34:29 +0000
Message-ID: <65291.rc311285300@nixpkgs.nixlore.dev>
In-Reply-To: <65291.patch.2f48ebbdcfc7@nixpkgs.nixlore.dev>
References: <65291@nixpkgs.nixlore.dev> <65291.patch.2f48ebbdcfc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65291#discussion_r311285300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpm-ostree/default.nix b/pkgs/tools/misc/rpm-ostree/default.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
>      libcap ostree rpm glib systemd polkit bubblewrap
>      json-glib libarchive libsolv librepo
>      pcre check python
> +     # libdnf
> +    json_c libmodulemd_1 utillinux sqlite cppunit

Why is `libmodulemd_1` required? When grepping https://github.com/projectatomic/rpm-ostree/tree/v2019.5, I do not see it being used anywhere.
