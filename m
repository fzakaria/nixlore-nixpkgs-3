From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: init at 0.2.2
Date: Sun, 22 Jul 2018 14:17:27 +0000
Message-ID: <43909.rc204241835@nixpkgs.nixlore.dev>
In-Reply-To: <43909.patch.0257a673c696@nixpkgs.nixlore.dev>
References: <43909@nixpkgs.nixlore.dev> <43909.patch.0257a673c696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43909#discussion_r204241835
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ ncurses nvidia_x11 cudatoolkit ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A (h)top like like task monitor for NVIDIA GPUs.";

`description` should not end with a period, see https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
