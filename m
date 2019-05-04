From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 15:07:20 +0000
Message-ID: <60198.rc280984752@nixpkgs.nixlore.dev>
In-Reply-To: <60198.rc280984015@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.rc280984015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280984752
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -20,9 +16,16 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +      versionPolicy = "none";

I saw that they marked a lot of even versions as unstable.
https://gitlab.gnome.org/GNOME/gstreamermm/blob/master/NEWS
