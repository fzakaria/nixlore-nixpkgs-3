From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 19:16:01 +0000
Message-ID: <20531.rc88720672@nixpkgs.nixlore.dev>
In-Reply-To: <20531.rc88706151@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev> <20531.rc88706151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#discussion_r88720672
X-GitHub-Login: vandenoever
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

I understand 'targets' in kdeWrapper. What is 'paths' for?
