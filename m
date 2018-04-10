From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-proxy: init at 2.5.2
Date: Tue, 10 Apr 2018 07:11:47 +0000
Message-ID: <38669.rc180316299@nixpkgs.nixlore.dev>
In-Reply-To: <38669.patch.340270cb4430@nixpkgs.nixlore.dev>
References: <38669@nixpkgs.nixlore.dev> <38669.patch.340270cb4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38669#discussion_r180316299
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig-proxy/default.nix b/pkgs/applications/misc/xmrig-proxy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1x10mrr58lc207zppzkjnhwah83kpxrqpa3idv01lyasv8mfkxzc";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libuv libmicrohttpd libuuid ];
> +
> +  postPatch = ''
> +    substituteInPlace src/donate.h --replace "kDonateLevel = 2;" "kDonateLevel = ${toString donateLevel};"

What does this value mean? what means a level of 2 and what means zero?
