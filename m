From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Mon, 23 Mar 2020 16:50:31 +0000
Message-ID: <81079.rc396600461@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc396492214@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc396492214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r396600461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch b/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch
> @@ -0,0 +1,58 @@
> [...]
> +@@ -127,6 +126,7 @@ function get_files_in_dir(path) {
> + }
> + 
> + function get_unichar(keyval) {
> ++    const Clutter = imports.gi.Clutter;
> +     let ch = Clutter.keysym_to_unicode(keyval);
> + 
> +     if (ch) {

We would have two patches:

* fix-deps.patch would remain nin nixpkgs repo
* the move of the import would be PR'd upstream and we would fetch the patch from there using fetchpatch until it gets merged.
