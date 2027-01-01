From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.rpcs3: init at 0-unstable-2026-12-29
Date: Fri, 01 Jan 2027 01:23:08 +0000
Message-ID: <609981.rc5113987169@nixpkgs.nixlore.dev>
In-Reply-To: <609981.rc5113608139@nixpkgs.nixlore.dev>
References: <609981@nixpkgs.nixlore.dev> <609981.rc5113608139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609981#discussion_r5113987169
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libretroPackages/cores/rpcs3.nix b/pkgs/by-name/li/libretroPackages/cores/rpcs3.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "WizzardSK";
> +    repo = "rpcs3-libretro";
> +    rev = "000469e3012540054b521398182ad34d1e0bbcf7";
> +    postCheckout = ''
> +      cd $out/3rdparty
> +      git submodule update --init --depth 1 \

Yes, it would download all 19 submodules, including the whole LLVM source, and we only need 6 of them. We use the nixpkgs versions for the others. The `rpcs3` package does the same.
