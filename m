From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernelshark: init at 0.9.8 & trace-cmd: 2.6 -> 2.8.3
Date: Sun, 28 Apr 2019 11:37:07 +0000
Message-ID: <60367.rc279190569@nixpkgs.nixlore.dev>
In-Reply-To: <60367.rc279189561@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev> <60367.rc279189561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367#discussion_r279190569
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-DTRACECMD_BIN_DIR=${trace-cmd}/bin"
> +    "-DTRACECMD_INCLUDE_DIR=${trace-cmd.dev}/include/trace-cmd"
> +    "-DTRACECMD_LIBRARY_DIR=${trace-cmd.lib}/lib"
> +    "-DTRACEEVENT_INCLUDE_DIR=${trace-cmd.dev}/include/trace-cmd"
> +    "-DTRACEEVENT_LIBRARY_DIR=${trace-cmd.lib}/lib"
> +  ];
> +
> +  preConfigure = ''cmakeFlagsArray=($cmakeFlagsArray "-D_INSTALL_PREFIX=$out")'';

That's much nicer indeed. Will adapt.
