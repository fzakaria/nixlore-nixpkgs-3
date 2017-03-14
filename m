From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 07:33:57 +0000
Message-ID: <23812.rc105841471@nixpkgs.nixlore.dev>
In-Reply-To: <23812.rc105813510@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.rc105813510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105841471
X-GitHub-Login: periklis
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

I could separate `postInstall` to build a `.desktop` for linux and an `.app` for macos. Let me known what you think.
