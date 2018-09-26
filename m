From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublimeMerge: init at 1058
Date: Wed, 26 Sep 2018 08:14:10 +0000
Message-ID: <47378.rc220465217@nixpkgs.nixlore.dev>
In-Reply-To: <47378.rc220460911@nixpkgs.nixlore.dev>
References: <47378@nixpkgs.nixlore.dev> <47378.rc220460911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47378#discussion_r220465217
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sublime-merge/common.nix b/pkgs/development/tools/sublime-merge/common.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +assert gksuSupport -> gksu != null;
> +
> +let
> +
> +  libPath = stdenv.lib.makeLibraryPath [glib xorg.libX11 gtk2 cairo pango];
> +  redirects = [ "/usr/bin/pkexec=${pkexecPath}" ]
> +    ++ stdenv.lib.optional gksuSupport "/usr/bin/gksudo=${gksu}/bin/gksudo";

I dropped something here, let's see: https://forum.sublimetext.com/t/sublime-tries-absolute-paths-for-pkexec-gksudo/39362
