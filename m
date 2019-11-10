From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] wxGTK: use GTK 3 by default
Date: Sun, 10 Nov 2019 02:59:53 +0000
Message-ID: <73145.rc344470325@nixpkgs.nixlore.dev>
In-Reply-To: <73145.patch.217a055bac68@nixpkgs.nixlore.dev>
References: <73145@nixpkgs.nixlore.dev> <73145.patch.217a055bac68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73145#discussion_r344470325
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5268,7 +5268,7 @@ in {
>    wxPython = self.wxPython30;
>  
>    wxPython30 = callPackage ../development/python-modules/wxPython/3.0.nix {
> -    wxGTK = pkgs.wxGTK30;
> +    wxGTK = pkgs.wxGTK30.override { withGtk2 = false; };

isn't this exactly what you're trying to avoid?
```suggestion
    wxGTK = pkgs.wxGTK30;
```
