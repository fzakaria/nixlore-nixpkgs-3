From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Wed, 29 May 2019 20:33:52 +0000
Message-ID: <62213.rc288755815@nixpkgs.nixlore.dev>
In-Reply-To: <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288755815
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "containers";
> +    repo = project;
> +    rev = "v${version}";
> +    sha256 = "08fgkbv7hq62lcq39za9pm2s2j92ismgrkvfm7acwbvajqh9syjb";
> +  };
> +
> +  nativeBuildInputs = [ git pkgconfig ];

Why is `git` now necessary? `fetchFromGitHub` & co do not need it at all and won't include the `.git` subdirectory anyway.

If there is some usage of git in the build system (e.g. running `git rev-parse HEAD` and checking `$?` to see if you're in a repo or not), would it be feasible to instead just include a `patchPhase` that instead fixed this to *not* use `git`?
