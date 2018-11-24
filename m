From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Sat, 24 Nov 2018 01:21:01 +0000
Message-ID: <49915.rc236029130@nixpkgs.nixlore.dev>
In-Reply-To: <49915.rc236009269@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev> <49915.rc236009269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#discussion_r236029130
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  prePatch = ''
> +    sed -i '/examples/d' CMakeLists.txt
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $dev/lib

Probably. Although it not set `*.so` symlinks to $dev/lib.
