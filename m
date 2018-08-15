From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Wed, 15 Aug 2018 09:29:55 +0000
Message-ID: <44288.rc210216323@nixpkgs.nixlore.dev>
In-Reply-To: <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210216323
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

- please quote the shell variable
- isn't this equivalent to `while ! mvn package ...`?
- is it possible to end up in an endless loop?
- what does that actually do? Download shouldn't be possible in the buildPhase
