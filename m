From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove bison2
Date: Mon, 06 Jan 2020 12:03:02 +0000
Message-ID: <77051.rc363266798@nixpkgs.nixlore.dev>
In-Reply-To: <77051.patch.731275872c4f@nixpkgs.nixlore.dev>
References: <77051@nixpkgs.nixlore.dev> <77051.patch.731275872c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77051#discussion_r363266798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix
> @@ -15,11 +15,15 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ autoreconfHook flex perl pkgconfig libintl bison2 glib ];
> +  nativeBuildInputs = [ autoreconfHook flex perl pkgconfig libintl bison glib ];
>    buildInputs = stdenv.lib.optional stdenv.isDarwin libunwind;
>    propagatedBuildInputs = [ glib libxml2 ];
>  
>    patches = [
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/flathub/com.xnview.XnRetro/master/gstreamer-0.10.36-bison3.patch";

```suggestion
      url = "https://github.com/flathub/com.xnview.XnRetro/raw/fec03bbe240f45aa10d7d4eea9d6f066d9b6ac9c/gstreamer-0.10.36-bison3.patch";
```
