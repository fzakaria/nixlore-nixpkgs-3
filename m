From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 15:06:03 +0000
Message-ID: <60198.rc280984720@nixpkgs.nixlore.dev>
In-Reply-To: <60198.rc280983084@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.rc280983084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280984720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
> @@ -36,11 +35,12 @@ in stdenv.mkDerivation rec {
>    passthru = {
>      updateScript = gnome3.updateScript {
>        packageName = pname;
> +      versionPolicy = "none";

Yeah, they often assume everyone is familiar with the versioning schema and then there are exceptions :confused:
