From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gobject-introspection: Fix macos shared lib paths
Date: Sat, 06 Oct 2018 07:28:32 +0000
Message-ID: <46312.rc223174723@nixpkgs.nixlore.dev>
In-Reply-To: <46312.patch.52f6bdd07584@nixpkgs.nixlore.dev>
References: <46312@nixpkgs.nixlore.dev> <46312.patch.52f6bdd07584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46312#discussion_r223174723
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
>    setupHook = ./setup-hook.sh;
>  
>    patches = [
> +    ./macos-shared-library.patch

Could you name the patch something like `macos-absolutize-relocatable-install-name` and add a coment with a brief description here?
