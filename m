From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 02:02:07 +0000
Message-ID: <23812.rc105813510@nixpkgs.nixlore.dev>
In-Reply-To: <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.patch.d61467af30b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105813510
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    url = "http://download.kde.org/stable/applications/${version}/src/${name}.tar.xz";
> +    sha256 = "0wcizav1z3n31n7qcc05mx42vl2rv71c7haaa8vn0ma39rj4iaqv";
> +  };
> +
> +  buildInputs = [ qt57.qtbase graphviz ];
> +  nativeBuildInputs = [ qmakeHook makeQtWrapper makeWrapper ];
> +
> +  postInstall = stdenv.lib.optionalString (stdenv.isDarwin) ''

I think this should also be available on Linux, at least `cgview`. I'm going to help with that.
