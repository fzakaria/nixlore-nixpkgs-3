From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Tue, 11 Jun 2019 00:57:20 +0000
Message-ID: <62213.rc292243684@nixpkgs.nixlore.dev>
In-Reply-To: <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
References: <62213@nixpkgs.nixlore.dev> <62213.patch.5c743b86a51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213#discussion_r292243684
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/conmon/default.nix b/pkgs/applications/virtualization/conmon/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = project;
> +    rev = "v${version}";
> +    sha256 = "08fgkbv7hq62lcq39za9pm2s2j92ismgrkvfm7acwbvajqh9syjb";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ glib systemd ] ++
> +    stdenv.lib.optionals stdenv.hostPlatform.isMusl [ glibc glibc.static ];

I'm confused here. Shouldn't this be `(!stdenv.hostPlatform.isMusl)` instead?
