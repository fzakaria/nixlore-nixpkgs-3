From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sat, 23 Nov 2019 21:54:04 +0000
Message-ID: <67284.rc349891959@nixpkgs.nixlore.dev>
In-Reply-To: <67284.rc349886114@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev> <67284.rc349886114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#discussion_r349891959
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -65,12 +65,13 @@ let majorVersion = "8";
>      /* Cross-gcc settings (build == host != target) */
>      crossMingw = targetPlatform != hostPlatform && targetPlatform.libc == "msvcrt";
>      stageNameAddon = if crossStageStatic then "-stage-static" else "-stage-final";
> -    crossNameAddon = if targetPlatform != hostPlatform then "-${targetPlatform.config}" + stageNameAddon else "";
> +    crossNameAddon = if targetPlatform != hostPlatform then "${targetPlatform.config}${stageNameAddon}-" else "";

OK, I think I have it fixed now. Do you know how I can test it?
