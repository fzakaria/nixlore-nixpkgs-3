From: "adsr" <adsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mle: init at 1.4.1
Date: Tue, 17 Sep 2019 13:51:25 +0000
Message-ID: <68949.rc325178428@nixpkgs.nixlore.dev>
In-Reply-To: <68949.rc325070582@nixpkgs.nixlore.dev>
References: <68949@nixpkgs.nixlore.dev> <68949.rc325070582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68949#discussion_r325178428
X-GitHub-Login: adsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mle/default.nix b/pkgs/applications/editors/mle/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "adsr";
> +    repo = "mle";
> +    rev = "v${version}";
> +    sha256 = "1yz6yrnib3k7kg30v2sllc13y328faf8k3nyh1y2s3rinf5fyzs2";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "-llua5.3" "-llua";

The version in trunk (`-llua5.3` / `<lua5.3/lua.h>`) works with Debian-based systems. Alternatives to this are using `pkg-config` or trying to guess the location of Lua dynamically. Personally I prefer this small patch as I find it the simplest to read.
