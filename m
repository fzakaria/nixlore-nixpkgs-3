From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Sat, 21 Mar 2020 17:51:34 +0000
Message-ID: <83021.rc396013516@nixpkgs.nixlore.dev>
In-Reply-To: <83021.rc395874076@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.rc395874076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r396013516
X-GitHub-Login: dasj19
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

@symphorien thanks for review... I fixed your points and added handling for a desktop file and its icon
