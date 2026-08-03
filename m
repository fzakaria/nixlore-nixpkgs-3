From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 03 Aug 2026 22:23:50 +0000
Message-ID: <513841.rc3708087038@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3708087038
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260803222350.hyvMI8NZPPSBRNyllpBt4CYo_hvtKpvEpQWRuHWYSao@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,143 @@
> [...]
> +      protobuf
> +      systemd
> +      libsystemtap
> +    ];
> +
> +    env.LDFLAGS = "-Wl,--copy-dt-needed-entries";
> +
> +    # Create fake os-release for build scripts

Patching the script itself is more reliable, no?
