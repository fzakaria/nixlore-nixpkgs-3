From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 16:15:41 +0000
Message-ID: <44288.rc210657148@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210216323@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210216323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210657148
X-GitHub-Login: Ekleog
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

It's the three lines at https://github.com/NixOS/nixpkgs/pull/44288/files/cccfa8f3953933147757d6790ad025e88de32dc0#diff-3f80555b27d7cb249ab01d104b052e6eR52 :)

For the equivalence, I'd guess maybe `mvn package` returns a different error code depending on whether it's a download failure or some other kind of failure? cc @Radvendii
