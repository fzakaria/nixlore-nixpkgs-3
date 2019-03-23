From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: add some fixes
Date: Sat, 23 Mar 2019 00:13:40 +0000
Message-ID: <57591.rc268371706@nixpkgs.nixlore.dev>
In-Reply-To: <57591.rc268316199@nixpkgs.nixlore.dev>
References: <57591@nixpkgs.nixlore.dev> <57591.rc268316199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57591#discussion_r268371706
X-GitHub-Login: pedropombeiro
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

Good point. The code does require the `file` command to be in the PATH elsewhere, but I solved this by wrapping `appimagetool`.
