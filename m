From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 17:44:13 +0000
Message-ID: <53300.rc245078055@nixpkgs.nixlore.dev>
In-Reply-To: <53300.patch.1ae7384ddb34@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.patch.1ae7384ddb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245078055
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/mod.nix b/pkgs/games/openra/mod.nix
> @@ -0,0 +1,86 @@
> [...]
> +    mod.src
> +    engine.src
> +  ];
> +
> +  sourceRoot = ".";
> +
> +  postUnpack = ''
> +    mv ${engine.src.name} ${mod.src.name}

So you can't build engine separately?
