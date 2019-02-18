From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Mon, 18 Feb 2019 01:33:25 +0000
Message-ID: <55367.rc257537042@nixpkgs.nixlore.dev>
In-Reply-To: <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r257537042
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

Is there a reason this is set? Pretty sure this shouldn't be here.
