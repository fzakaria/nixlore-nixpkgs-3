From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-proxy: init at 2.5.2
Date: Tue, 10 Apr 2018 11:21:49 +0000
Message-ID: <38669.rc180383725@nixpkgs.nixlore.dev>
In-Reply-To: <38669.rc180316299@nixpkgs.nixlore.dev>
References: <38669@nixpkgs.nixlore.dev> <38669.rc180316299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38669#discussion_r180383725
X-GitHub-Login: aij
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

It's the default percentage of hashpower to donate to the xmrig developer. Comment added.

It is commented fairly well upstream: https://github.com/xmrig/xmrig-proxy/blob/694446bb72b1b31fba6d46f6d8ee13f2f08407c0/src/donate.h

I based this on 5d86c50057173cb8bf82012e535ea991d9bb3f6b, assuming the same reasoning applies here as well.

I have fewer than 256 workers, so this doesn't actually affect me, but I dislike pickpocket-style "donations" on principle.
