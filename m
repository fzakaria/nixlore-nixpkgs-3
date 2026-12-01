From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 01 Dec 2026 12:13:49 +0000
Message-ID: <513841.rc4753909611@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708087038@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708087038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4753909611
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201121349.b1wglDduNh9nc6IkImE7JiPle2frL5tFBUDs7NyHOf4@z>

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

Backported this patch https://github.com/Xilinx/XRT/commit/77d7a16ae16c5067a81b9a635e159d81052155f6.patch?full_index=1 that fix the issue upstream
