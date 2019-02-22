From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Fri, 22 Feb 2019 03:04:28 +0000
Message-ID: <55367.rc259199358@nixpkgs.nixlore.dev>
In-Reply-To: <55367.rc257537042@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.rc257537042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r259199358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Lightweight implementation of some Unix command line utilities";
> +    homepage = "http://landley.net/toybox/";
> +    license = licenses.bsd0;
> +    platforms = with platforms; linux ++ darwin ++ freebsd;
> +    maintainers = [ maintainers.hhm ];
> +    priority = 10;

Oh interesting, yeah it would probably be best if `nixos-rebuild` depended on `coreutils` explicitly, that would be a nice PR.

I get the argument that we don't want to have the user have problems because they use a different set of such utilities. But on the other hand they kind of ask for it if they install toybox to begin with, they wouldn't install it to use the standard `coreutils` commands.

I think for now it's fine to keep this priority low for toybox because this is the safer default, we can always remove this later. If the user really wants to use the toybox versions, they can override the priority.
