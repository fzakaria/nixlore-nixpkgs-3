From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ps3netsrv: init at 1.1.0
Date: Thu, 29 Sep 2016 13:34:36 +0000
Message-ID: <19035.rc81137123@nixpkgs.nixlore.dev>
In-Reply-To: <19035.patch.6353f8523d14@nixpkgs.nixlore.dev>
References: <19035@nixpkgs.nixlore.dev> <19035.patch.6353f8523d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19035#discussion_r81137123
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ps3netsrv/default.nix b/pkgs/servers/ps3netsrv/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://github.com/dirkvdb/ps3netsrv--";
> +    fetchSubmodules = true;
> +    rev = "e54a66cbf142b86e2cffc1701984b95adb921e81";
> +    sha256 = "09hvmfzqy2jckpsml0z1gkcnar8sigmgs1q66k718fph2d3g54sa";
> +  };
> +
> +  nativeBuildInputs = [ gnugrep ];
> +  buildPhase = "make CXX=g++";

This will fail with clang. Use `make CXX=$CXX` instead.
