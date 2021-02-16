From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: add runtime-shell.patch for cross-compilation
Date: Tue, 16 Feb 2021 00:37:04 +0000
Message-ID: <87437.rc576484190@nixpkgs.nixlore.dev>
In-Reply-To: <87437.patch.c30317ffe999@nixpkgs.nixlore.dev>
References: <87437@nixpkgs.nixlore.dev> <87437.patch.c30317ffe999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87437#discussion_r576484190
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, fetchpatch, fetchFromGitHub, autoreconfHook, libxslt, libxml2
>  , docbook_xml_dtd_45, docbook_xsl, itstool, flex, bison
>  , pam ? null, glibcCross ? null
> +, bash

Needs to be changed to `runtimeShell` to make this evaluate.
