From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Wed, 15 Aug 2018 09:34:03 +0000
Message-ID: <44288.rc210217293@nixpkgs.nixlore.dev>
In-Reply-To: <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210217293
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        outputHashMode = "recursive";
> +        outputHash = "15bbi7z9v601all9vr2azh8nk8rpz2vd91yvvw8id6birnbhn3if";
> +    };
> +
> +    nativeBuildInputs = [ jdk maven makeWrapper ];
> +
> +    buildPhase = ''
> +        mvn package --offline -Dmaven.repo.local=$( \

Please quote the `$(...)`
