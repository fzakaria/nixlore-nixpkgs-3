From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Fri, 22 Mar 2019 18:46:05 +0000
Message-ID: <58128.rc268296828@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r268296828
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Jalali calendar is a small and portable free software library to manipulate date and time in Jalali calendar system";
> +    homepage =  https://github.com/behdad/bicon;
> +    license = licenses.lgpl21;
> +    maintainers = [ maintainers.linarcx ];
> +    platforms = platforms.all;

Will this build for FreeBSD, Darwin and all those? Maybe FreeBSD, but I'm thinking it might not for Darwin, considering this line from their repo:

> This program currently can be used under **Linux console**, or [...]

In this case, `platforms.linux` is preferred (assuming it also builds and run for aarch64, but this can be verified).
