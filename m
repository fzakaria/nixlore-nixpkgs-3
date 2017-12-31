From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Clean, reducing duplication
Date: Sun, 31 Dec 2017 00:25:02 +0000
Message-ID: <33188.rc159131690@nixpkgs.nixlore.dev>
In-Reply-To: <33188.patch.76b590405a3e@nixpkgs.nixlore.dev>
References: <33188@nixpkgs.nixlore.dev> <33188.patch.76b590405a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33188#discussion_r159131690
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -1,18 +1,19 @@
> [...]
> +            else null
>  , enableRelease ? true
>  , enableDebug ? false
>  , enableSingleThreaded ? false
>  , enableMultiThreaded ? true
>  , enableShared ? !(hostPlatform.libc == "msvcrt") # problems for now
>  , enableStatic ? !enableShared
> -, enablePIC ? false

This is unused, and hardening provides it anyways
