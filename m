From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding kafkacat
Date: Fri, 29 Sep 2017 21:47:17 +0000
Message-ID: <29792.rc141975357@nixpkgs.nixlore.dev>
In-Reply-To: <29792.rc141852761@nixpkgs.nixlore.dev>
References: <29792@nixpkgs.nixlore.dev> <29792.rc141852761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29792#discussion_r141975357
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafkacat/default.nix b/pkgs/development/tools/kafkacat/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "edenhill";
> +    repo = "kafkacat";
> +    rev = "${version}";
> +    sha256 = "1fgs04rclgfwri6vd9lj0mw545nmscav9p6kh7r28k5ap2g0gak5";
> +  };
> +
> +  buildInputs = [ zlib perl pkgconfig rdkafka yajl ];

All programs that run during the build are `nativeBuildInputs`, and basically all libraries are `buildInputs`. `pkgconfig` is a program.

Until recently `pkgconfig` was explicitly automatically promoted from `buildInputs` into `nativeBuildInputs` so there was no practical difference. Since #29584 it is no longer the case, and packages with `pkgconfig` in `buildInputs` are broken for cross compilation.
