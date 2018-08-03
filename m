From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: add patch file to the repo
Date: Fri, 03 Aug 2018 13:34:58 +0000
Message-ID: <44396.rc207545717@nixpkgs.nixlore.dev>
In-Reply-To: <44396.patch.e3c5fa7450f0@nixpkgs.nixlore.dev>
References: <44396@nixpkgs.nixlore.dev> <44396.patch.e3c5fa7450f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44396#discussion_r207545717
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bazaar/default.nix b/pkgs/applications/version-management/bazaar/default.nix
> @@ -21,11 +20,7 @@ python2Packages.buildPythonApplication rec {
>    patches = [
>      # Bazaar can't find the certificates alone
>      ./add_certificates.patch
> -    (fetchpatch {
> -      url = "https://bazaar.launchpad.net/~brz/brz/trunk/revision/6754";

It looks like the .patch file is now at https://bazaar.launchpad.net/~brz/brz/trunk/diff/6754?context=3 instead. Can we just fetchpatch that URL instead of embedding the patch in the repo?
