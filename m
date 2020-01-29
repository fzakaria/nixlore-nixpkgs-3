From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 22:38:02 +0000
Message-ID: <78772.rc372670269@nixpkgs.nixlore.dev>
In-Reply-To: <78772.rc372503132@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.rc372503132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372670269
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-ignis/default.nix b/pkgs/development/python-modules/qiskit-ignis/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cp -r $src/test $out
> +  '';
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    cd $out && eval "stestr run"
> +
> +    runHook postCheck

Is there a shortcut for getting back to the build source directory (if using fetchFromGitHub: /build/source, but if using fetchPypi: /build/$pname-$version). Most of my issues are because it feels inconsistent where the tests are run from (i.e. what ``pwd`` returns). Sometimes it's $out, sometimes it's /build/source.
