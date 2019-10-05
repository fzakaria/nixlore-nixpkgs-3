From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: add video and pdf preview options
Date: Sat, 05 Oct 2019 09:41:18 +0000
Message-ID: <70432.rc331740839@nixpkgs.nixlore.dev>
In-Reply-To: <70432.patch.a8014460a67d@nixpkgs.nixlore.dev>
References: <70432@nixpkgs.nixlore.dev> <70432.patch.a8014460a67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70432#discussion_r331740839
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -52,6 +58,12 @@ python3Packages.buildPythonApplication rec {
>      # give image previews out of the box when building with w3m
>      substituteInPlace ranger/config/rc.conf \
>        --replace "set preview_images false" "set preview_images true"
> +  '' + optionalString pdfPreviewSupport ''
> +    # edits scope.sh and enables video previews via ffmpegthumbnailer

You swapped the comments around it seems.
