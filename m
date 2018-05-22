From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:28:23 +0000
Message-ID: <40907.rc189755845@nixpkgs.nixlore.dev>
In-Reply-To: <40907.patch.e9e044abbb96@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev> <40907.patch.e9e044abbb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#discussion_r189755845
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
> @@ -1,46 +1,44 @@
> [...]
> -    "WITH_BASHCOMPLETION=yes"
> -    "WITH_WGQUICK=yes"
> -    "WITH_SYSTEMDUNITS=${if useSystemd then "yes" else "no"}"
>      "DESTDIR=$(out)"
>      "PREFIX=/"
> -    "-C" "tools"
> +    "WITH_BASHCOMPLETION=yes"
> +    "WITH_SYSTEMDUNITS=yes"

Why not keep the useSystemd mark in here? It's indeed really useless on macOS.
