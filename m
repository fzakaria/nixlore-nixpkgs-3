From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 17:59:22 +0000
Message-ID: <20531.rc88706151@nixpkgs.nixlore.dev>
In-Reply-To: <20531.patch.327c7060148e@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev> <20531.patch.327c7060148e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#discussion_r88706151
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

Use [`kdeWrapper`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/kde-5/applications/dolphin.nix#L27) instead of `wrapQtProgram`. The closure size will be smaller and all the necessary runtime dependencies will be found.
