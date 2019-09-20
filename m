From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bamf: generate bamf-2.index
Date: Fri, 20 Sep 2019 21:38:14 +0000
Message-ID: <55470.rc326811659@nixpkgs.nixlore.dev>
In-Reply-To: <55470.rc326807471@nixpkgs.nixlore.dev>
References: <55470@nixpkgs.nixlore.dev> <55470.rc326807471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55470#discussion_r326811659
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bamf/bamf-index.patch b/pkgs/development/libraries/bamf/bamf-index.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/bamf-matcher.c
> ++++ b/src/bamf-matcher.c
> +@@ -1405,7 +1405,7 @@ fill_desktop_file_table (BamfMatcher * self,
> + 
> +       bamf_matcher_add_new_monitored_directory (self, directory);
> + 
> +-      bamf_file = g_build_filename (directory, BAMF_INDEX_NAME, NULL);
> ++      bamf_file = g_build_filename ("/run/current-system/sw/share/applications", BAMF_INDEX_NAME, NULL);

I was to lazy to patch it to probably construct file names in $XDG_DATA_DIRS/applications/bamf.index.
Loading a bamf index won't work on other distros, but further down in the code it can load the table from a directory if the file doesn't exist.
