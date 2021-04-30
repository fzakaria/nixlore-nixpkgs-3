From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add Themix GUI theme designer (a.k.a. Oomox) packages
Date: Fri, 30 Apr 2021 12:39:31 +0000
Message-ID: <87054.rc623844594@nixpkgs.nixlore.dev>
In-Reply-To: <87054.patch.9dd4ec7686cb@nixpkgs.nixlore.dev>
References: <87054@nixpkgs.nixlore.dev> <87054.patch.9dd4ec7686cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87054#discussion_r623844594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/themix/theme-oomox/default.nix b/pkgs/applications/misc/themix/theme-oomox/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  patches = [
> +    (let
> +       rev = "b695fcb8d303f804c53d85ad7d6396b0cd2b29b4";
> +       sha256 = "0696bvj8pddf34pnljkxbnl2za6ah80a5rmjj89qjs122xg50n0d";
> +     in
> +     fetchpatch {
> +       url = "https://github.com/themix-project/oomox-gtk-theme/commit/${rev}.patch";
> +       inherit sha256;

```suggestion
     fetchpatch {
       url = "https://github.com/themix-project/oomox-gtk-theme/commit/b695fcb8d303f804c53d85ad7d6396b0cd2b29b4.patch";
       sha256 = "0696bvj8pddf34pnljkxbnl2za6ah80a5rmjj89qjs122xg50n0d";
```
