From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 19:44:31 +0000
Message-ID: <20531.rc88725922@nixpkgs.nixlore.dev>
In-Reply-To: <20531.rc88706151@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev> <20531.rc88706151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#discussion_r88725922
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/kde-5/applications/akonadi.nix b/pkgs/desktops/kde-5/applications/akonadi.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  propagatedBuildInputs = [
> +    mariadb
> +    postgresql
> +  ];
> +
> +  postInstall = ''
> +    wrapQtProgram "$out/bin/akonadi_agent_launcher"

`paths` is for extra runtime dependencies, to break circular dependency chains. For example, `dolphin-plugins` depends on `dolphin`, but `dolphin` needs to be wrapped to find the plugins. So, we make `dolphin-plugins` depend on `dolphin.unwrapped` and only the `dolphin` wrapper depends on `dolphin-plugins`.

For packages that depend on `akonadi` at compile time (i.e. they need headers, CMake files, etc.) put `akonadi.unwrapped` in their `buildInputs` instead.
