From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkfan: 0.9.3 -> 1.0.1
Date: Sun, 17 Feb 2019 09:53:06 +0000
Message-ID: <55895.rc257496897@nixpkgs.nixlore.dev>
In-Reply-To: <55895.rc257487197@nixpkgs.nixlore.dev>
References: <55895@nixpkgs.nixlore.dev> <55895.rc257487197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55895#discussion_r257496897
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thinkfan/default.nix b/pkgs/tools/system/thinkfan/default.nix
> @@ -1,15 +1,25 @@
> [...]
> +    repo = "thinkfan";
> +    rev = "${version}";
> +    sha256 = "1983p8aryfgpyhflh5r5xz27y136a4vvm7plgrg44q4aicqbcp8j";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  configureFlags = [
> +    "-DCMAKE_INSTALL_DOCDIR==share/doc/${name}"

One equal sign is enough. (See e.g. https://linux.die.net/man/1/cmake)
