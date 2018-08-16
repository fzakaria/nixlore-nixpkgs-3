From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] global-platform-pro: init at 0.3.10-rc11
Date: Thu, 16 Aug 2018 15:16:28 +0000
Message-ID: <44288.rc210636917@nixpkgs.nixlore.dev>
In-Reply-To: <44288.rc210217348@nixpkgs.nixlore.dev>
References: <44288@nixpkgs.nixlore.dev> <44288.rc210217348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44288#discussion_r210636917
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/global-platform-pro/default.nix b/pkgs/development/tools/global-platform-pro/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +        outputHash = "15bbi7z9v601all9vr2azh8nk8rpz2vd91yvvw8id6birnbhn3if";
> +    };
> +
> +    nativeBuildInputs = [ jdk maven makeWrapper ];
> +
> +    buildPhase = ''
> +        mvn package --offline -Dmaven.repo.local=$( \
> +            cp -dpR ${deps}/.m2 ./ && \

I've simplified a bit this part of the code on my way :) should have paid more attention to having simple code when I first packaged it, I guess.
