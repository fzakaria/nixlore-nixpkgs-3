From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: init at 2.3.0
Date: Tue, 22 Jan 2019 15:50:28 +0000
Message-ID: <54434.rc249839432@nixpkgs.nixlore.dev>
In-Reply-To: <54434.rc249630076@nixpkgs.nixlore.dev>
References: <54434@nixpkgs.nixlore.dev> <54434.rc249630076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54434#discussion_r249839432
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gscan2pdf/default.nix b/pkgs/applications/graphics/gscan2pdf/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapGAppsHook
> +  '';
> +
> +  outputs = [ "out" "man" ];
> +  doCheck = false; # Unable to run graphical tests

I disabled a test requiring a missing decoder in ImageMagick (`convert: no decode delegate for this image format 'DJVU' @ error/constitute.c/ReadImage/504.`).
Adding `djvulibre` to the inputs doesn't seem to be enough.

The other tests are passing.
