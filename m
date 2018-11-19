From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 23:01:18 +0000
Message-ID: <50527.rc234814671@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234475608@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234475608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234814671
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/setup-hook.sh b/pkgs/development/tools/build-managers/ninja/setup-hook.sh
> @@ -1,26 +1,21 @@
> [...]
>  
> -        echoCmd 'build flags' "${flagsArray[@]}"
> -        ninja "${flagsArray[@]}"
> -        unset flagsArray
> -    fi
> +    echoCmd 'build flags' "${flagsArray[@]}"
> +    ninja "${flagsArray[@]}"
> +    unset flagsArray

`runHook` is a function, it has a new scope without local variables of the current function.
