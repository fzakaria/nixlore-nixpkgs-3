From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Thu, 22 Feb 2018 14:14:24 +0000
Message-ID: <35334.rc169966092@nixpkgs.nixlore.dev>
In-Reply-To: <35334.patch.36e5d73f250e@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev> <35334.patch.36e5d73f250e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#discussion_r169966092
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/patchwork/default.nix b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    pkgs = import path {};
> +    yarn = yarn.override { inherit nodejs; };
> +  });
> +
> +  nodeHeaders = fetchurl {
> +    url = "https://nodejs.org/download/release/v${nodejs.version}/node-v${nodejs.version}-headers.tar.gz";
> +    sha256 = "1993kcghzr56zmw5sdj8wr8c42mna25806bcjknfxnh62zl4hwpg";
> +  };

I'm doing the exact same thing in another project and it breaks every time I update nixpkgs and the nodejs has been bumped. I think the nodejs package should export the headers in another output like `nodejs.dev`
