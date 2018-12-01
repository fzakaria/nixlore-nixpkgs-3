From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 410.78 -> 415.25
Date: Sat, 01 Dec 2018 16:46:47 +0000
Message-ID: <50861.rc238069219@nixpkgs.nixlore.dev>
In-Reply-To: <50861.patch.eb9d410e2249@nixpkgs.nixlore.dev>
References: <50861@nixpkgs.nixlore.dev> <50861.patch.eb9d410e2249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50861#discussion_r238069219
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -19,10 +19,17 @@ rec {
> [...]
> -    settingsSha256 = "1677g7rcjbcs5fja1s4p0syhhz46g9x2qqzyn3wwwrjsj7rwaz77";
> -    persistencedSha256 = "01kvd3zp056i4n8vazj7gx1xw0h4yjdlpazmspnsmwg24ijb82x4";
> +    version = "415.18";
> +    sha256_64bit = "0l463rhxybwpmq86bd5sg8nxakl0awvdk1nf1lbm1d88a80m4paq";
> +    settingsSha256 = "1zk1g8hl6ifqpygqvc1qrid8zhcl5rq553d47sqkd0ry6f7agzz4";
> +    persistencedSha256 = "0zb6sd1vjbz0ynvp0qz13zqj1j1sq9j0si09c41nzj9n7z3rq2dz";
> +
> +    patches = lib.optional (kernel.meta.branch == "4.20") [

Should these patches be merged?
