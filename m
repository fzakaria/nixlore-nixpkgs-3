From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Tue, 14 May 2019 01:15:52 +0000
Message-ID: <56279.rc283593399@nixpkgs.nixlore.dev>
In-Reply-To: <56279.patch.14d6278f7029@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.patch.14d6278f7029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r283593399
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/btpd/default.nix b/pkgs/applications/networking/p2p/btpd/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "btpd";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0r8jml306jjfr0cpmgjv78kjln0pq899vj1v3pgnys2j6i3wq9s0";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ openssl ];

It seems to build with `openssl_1_1` as well, so I suggest to use that instead, as eventually [it should become the default](https://github.com/NixOS/nixpkgs/pull/22357).
