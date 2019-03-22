From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Fri, 22 Mar 2019 18:58:21 +0000
Message-ID: <58128.rc268300973@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r268300973
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  configureFlags = [
> +    "--enable-fribidi --with-gtk=2.0,3.0"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Jalali calendar is a small and portable free software library to manipulate date and time in Jalali calendar system";
> +    homepage =  https://github.com/behdad/bicon;
> +    license = licenses.lgpl21;

The license seems [a bit complex](https://github.com/behdad/bicon/blob/master/COPYING). The `meta.license` field can be a list, meaning you should be able to add the different licenses listed there to better document the package.
