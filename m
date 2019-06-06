From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Thu, 06 Jun 2019 14:19:17 +0000
Message-ID: <61348.rc291206229@nixpkgs.nixlore.dev>
In-Reply-To: <61348.patch.3d808802f52c@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev> <61348.patch.3d808802f52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#discussion_r291206229
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -8,6 +8,17 @@ with stdenv.lib;
>  let
>    baseVersion = "4.9";
>    revision = "1";
> +
> +  # Fetch clang from qt vendor, this contains submodules like this:
> +  # clang<-clang-tools-extra<-clazy.
> +  clang_qt_vendor = llvmPackages_8.clang-unwrapped.overrideAttrs (oldAttrs: rec {
> +  src = fetchgit {

Ident override contents.
