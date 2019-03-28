From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Thu, 28 Mar 2019 21:48:57 +0000
Message-ID: <58504.rc270212544@nixpkgs.nixlore.dev>
In-Reply-To: <58504.rc270207188@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev> <58504.rc270207188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#discussion_r270212544
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
> @@ -1,20 +1,40 @@
> [...]
> -        $configureFlags ${configureFlagsArray[@]}
> +    local flagsArray=(@crossFlags@);
> +    for flag in $configureFlags "${configureFlagsArray[@]}";
> +    do
> +        if [[
> +        # waf does not support these flags, but they are "blindly" added by the
> +        # pkgsStatic overlay, for example.
> +              $flag != "--enable-static"

This would be a more invasive change. Would you prefer I change the PR to do this?
