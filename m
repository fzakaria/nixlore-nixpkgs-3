From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: extend PATH and LD_LIBRARY_PATH
Date: Sun, 26 May 2019 14:30:06 +0000
Message-ID: <62040.rc287600500@nixpkgs.nixlore.dev>
In-Reply-To: <62040.rc287573676@nixpkgs.nixlore.dev>
References: <62040@nixpkgs.nixlore.dev> <62040.rc287573676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62040#discussion_r287600500
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
> @@ -52,8 +52,8 @@ let
>    etcProfile = writeText "profile" ''
>      export PS1='${name}-chrootenv:\u@\h:\w\$ '
>      export LOCALE_ARCHIVE='/usr/lib/locale/locale-archive'
> -    export LD_LIBRARY_PATH='/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32'
> -    export PATH='/run/wrappers/bin:/usr/bin:/usr/sbin'
> +    export LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32:$LD_LIBRARY_PATH"

Section 2.3 Token Recognition from http://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html#tag_18_03 specifies this.
