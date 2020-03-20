From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Fri, 20 Mar 2020 20:27:20 +0000
Message-ID: <83021.rc395874076@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r395874076
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  postFixup = "wrapProgram $out/bin/gcstar --prefix PERL5LIB : $PERL5LIB";
> +
> +  outputs = [ "out" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://launchpad.net/gcstar;
> +    description = "GCstar is an application for managing your collections.";

As per https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md, `meta.description` should:
    * Be capitalized.
    * Not start with the package name.
    * Not have a period at the end.
