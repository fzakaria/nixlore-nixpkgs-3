From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:14:18 +0000
Message-ID: <44288.rc210636152@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210216323@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210216323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210636152
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    '') ];
> +
> +    deps = stdenv.mkDerivation {
> +        name = "${name}-deps";
> +        inherit src patches;
> +        nativeBuildInputs = [ jdk maven ];
> +        buildPhase = ''
> +            while mvn package -Dmaven.repo.local=$out/.m2 -Dmaven.wagon.rto=5000; [ $? = 1 ]; do

- I… think it is. Tried building with while ! mvn package … and it appears to build, at least :)

Then I think using that would be a bit nicer :) Although it is not 100% equivalent since `! command` will be true at any exit code other than 0, I think that is what is meant anyways.
