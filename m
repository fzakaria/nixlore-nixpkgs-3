From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Mon, 14 Dec 2026 17:31:28 +0000
Message-ID: <520196.rc4917298751@nixpkgs.nixlore.dev>
In-Reply-To: <520196@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4917298751
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173128.OSF_THgTv0xZd6nBPF_I145Z_HBr0ZNMwtafAj7QQKo@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "foxglove";
> +    repo = "mcap";
> +    rev = "releases/python/mcap/v${finalAttrs.version}";
> +    hash = "sha256-DzXce7PP/4qL/wY7Mn6JOsb28TAOcoLulSLnO8c+djw=";
> +    fetchLFS = true;
> +  };
> +
> +  sourceRoot = "source/python/mcap";

 Use sourceRoot = "${finalAttrs.src.name}/python/mcap"; instead of  hard-coding source/
