From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Fri, 22 Mar 2019 19:47:59 +0000
Message-ID: <57591.rc268316199@nixpkgs.nixlore.dev>
In-Reply-To: <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.patch.cad4b8574ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268316199
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/nix.patch b/pkgs/tools/package-management/appimagekit/nix.patch
> @@ -172,3 +172,16 @@ index cf5fd5c..4f48dbc 100644
> [...]
> +--- a/src/appimagetool.c
> ++++ b/src/appimagetool.c
> +@@ -348,7 +345,7 @@ void extract_arch_from_text(gchar *archname, const gchar* sourcename, bool* arch
> + void guess_arch_of_file(const gchar *archfile, bool* archs) {
> +     char line[PATH_MAX];
> +     char command[PATH_MAX];
> +-    sprintf(command, "/usr/bin/file -L -N -b %s", archfile);
> ++    sprintf(command, "file -L -N -b %s", archfile);

This relies on `file` being present in $PATH. How about doing it with `substituteInPlace`. Here is an example:
https://github.com/NixOS/nixpkgs/blob/60a09a9dcc41bc92478a52fa6c05a2074b943f8c/pkgs/tools/X11/xdg-utils/default.nix#L47-L48
