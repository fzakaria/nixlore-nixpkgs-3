From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: extend PATH and LD_LIBRARY_PATH
Date: Sat, 25 May 2019 21:10:58 +0000
Message-ID: <62040.rc287575094@nixpkgs.nixlore.dev>
In-Reply-To: <62040.rc287573676@nixpkgs.nixlore.dev>
References: <62040@nixpkgs.nixlore.dev> <62040.rc287573676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62040#discussion_r287575094
X-GitHub-Login: primeos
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

Care to elaborate? I would keep them as they don't cause any harm (and I personally prefer quoting everything by default). While it shouldn't make a difference for Bash, there are or at least where shell where it does make a difference (IIRC).
