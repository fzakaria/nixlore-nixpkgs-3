From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 07:56:42 +0000
Message-ID: <65250.rc305714985@nixpkgs.nixlore.dev>
In-Reply-To: <65250.rc305709450@nixpkgs.nixlore.dev>
References: <65250@nixpkgs.nixlore.dev> <65250.rc305709450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250#discussion_r305714985
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix b/pkgs/misc/cups/drivers/fxlinuxprintutil/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://onlinesupport.fujixerox.com/driver_downloads/fxlinuxpdf112119031.zip";
> +    sha256 = "1mv07ch6ysk9bknfmjqsgxb803sj6vfin29s9knaqv17jvgyh0n3";
> +    curlOpts = "--user-agent Mozilla/5.0";  # HTTP 410 otherwise
> +  };
> +
> +  patches = [ ./fxlputil.patch ./fxlputil.tcl.patch ./fxlocalechk.tcl.patch ];

yeah those were my own — fxlputil.tcl.patch replaces the code that looks for Tcl packages in the working directory and /usr/lib or /usr/lib64 with /nix/store/fxlinuxprintutil/lib, while fxlocalechk.tcl.patch replaces the code that looks for X11’s locale.alias in /usr/share/X11/locale or /usr/lib/X11/locale with /nix/store/libX11/share/X11/locale
