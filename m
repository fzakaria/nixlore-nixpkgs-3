From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Wed, 15 Aug 2018 09:35:02 +0000
Message-ID: <44288.rc210217523@nixpkgs.nixlore.dev>
In-Reply-To: <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.patch.6195eee47a11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210217523
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    nativeBuildInputs = [ jdk maven makeWrapper ];
> +
> +    buildPhase = ''
> +        mvn package --offline -Dmaven.repo.local=$( \
> +            cp -dpR ${deps}/.m2 ./ && \
> +            chmod +w -R .m2 && \
> +            pwd \

Any reason this chain of commands is all within the `$()`? As far as I see nothing here should change the `pwd`.
