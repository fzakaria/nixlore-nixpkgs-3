From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notbit: init at 2018-01-09
Date: Wed, 10 Jan 2018 23:10:30 +0000
Message-ID: <33682.rc160825180@nixpkgs.nixlore.dev>
In-Reply-To: <33682.patch.d25a65b0f07d@nixpkgs.nixlore.dev>
References: <33682@nixpkgs.nixlore.dev> <33682.patch.d25a65b0f07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33682#discussion_r160825180
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/notbit/default.nix b/pkgs/applications/networking/mailreaders/notbit/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo   = "notbit";
> +    rev    = "8b5d3d2da8ce54abae2536b4d97641d2c798cff3";
> +    sha256 = "1623n0lvx42mamvb2vwin5i38hh0nxpxzmkr5188ss2x7m20lmii";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +
> +  buildInputs = [ makeWrapper openssl gettext ];

Is `makeWrapper` invoked via a hook or something? Otherwise, it seems unused (and should probably be treated as native if it is used).
