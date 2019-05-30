From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Thu, 30 May 2019 08:36:23 +0000
Message-ID: <62213.rc288905256@nixpkgs.nixlore.dev>
In-Reply-To: <62213.rc288755815@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.rc288755815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r288905256
X-GitHub-Login: saschagrunert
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

Yeah its the second reason. I excluded git since it won't be needed in further versions because of an upstream fix of within the build process.
