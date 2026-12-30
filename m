From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maki: init at 0.8.3
Date: Wed, 30 Dec 2026 09:33:18 +0000
Message-ID: <608661.rc5096419761@nixpkgs.nixlore.dev>
In-Reply-To: <608661.patch.648969094dcd@nixpkgs.nixlore.dev>
References: <608661@nixpkgs.nixlore.dev> <608661.patch.648969094dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608661#discussion_r5096419761
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230093318.IFEgeLoo9uzBMFtxMBApG3Ch387ahQ62bf4zj58GqwY@z>

> diff --git a/pkgs/by-name/ma/maki/package.nix b/pkgs/by-name/ma/maki/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [
> +    zstd
> +    aws-lc
> +  ];
> +
> +  env.MAKI_DISABLE_UPDATE = "1";

The bin output should be wrapped with this env var set as well.
