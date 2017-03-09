From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrax: 1.8.2 -> 1.9.8
Date: Thu, 09 Mar 2017 00:12:13 +0000
Message-ID: <23649.rc105058504@nixpkgs.nixlore.dev>
In-Reply-To: <23649.patch.d639498ed9da@nixpkgs.nixlore.dev>
References: <23649@nixpkgs.nixlore.dev> <23649.patch.d639498ed9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23649#discussion_r105058504
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21557,18 +21557,23 @@ in {
> [...]
>      };
>  
> -    propagatedBuildInputs = with self; [ requests2 ];
> -    doCheck = false;
> +    # no good reason given in commit why limited, and seems to work
> +    patchPhase = ''
> +      substituteInPlace "setup.py"                                     \
> +              --replace "==2.27.0" ""

It would be also interesting what is before `==` for later updates.
