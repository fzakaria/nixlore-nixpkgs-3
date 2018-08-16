From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:11:37 +0000
Message-ID: <44288.rc210635129@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210216955@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210216955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210635129
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        nativeBuildInputs = [ jdk maven ];
> +        buildPhase = ''
> +            while mvn package -Dmaven.repo.local=$out/.m2 -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
> +                echo "timeout, restart maven to continue downloading"
> +            done
> +        '';
> +        # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
> +        installPhase = ''find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete'';

Done, and split the line :) (even though it's `$out` so it's guaranteed to not contain spaces, I do understand what you mean by wanting to always quote variables :))

As for where this is installing anything, my understanding of this code (from `gephy`) is that the `buildPhase` is doing the downloading, and the `installPhase` is doing the cleanup. This is similar to the usual way of doing the build in the `buildPhase` and then copying only what's required in the `installPhase`, so I think it makes more or less sense? :)
