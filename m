From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 22:15:24 +0000
Message-ID: <50527.rc234802474@nixpkgs.nixlore.dev>
In-Reply-To: <50527.rc234475608@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev> <50527.rc234475608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#discussion_r234802474
X-GitHub-Login: matthewbauer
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

I noticed that too but thought it might be to avoid it leaking into the post hook?
