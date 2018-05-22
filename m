From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:42:11 +0000
Message-ID: <40907.rc189757839@nixpkgs.nixlore.dev>
In-Reply-To: <40907.rc189755845@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev> <40907.rc189755845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#discussion_r189757839
X-GitHub-Login: lukateras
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

Smaller variability helps package maintenance. In this case, `useSystemd` required conditional patch in `postFixup` phase. Given that it's just a text file, it seems to be easier to copy and patch anyway than to decide based on platform.
