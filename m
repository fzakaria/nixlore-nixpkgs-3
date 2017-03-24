From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direwolf: 1.2 -> 1.3
Date: Fri, 24 Mar 2017 15:27:18 +0000
Message-ID: <24105.rc107929330@nixpkgs.nixlore.dev>
In-Reply-To: <24105.patch.65db7d1cd704@nixpkgs.nixlore.dev>
References: <24105@nixpkgs.nixlore.dev> <24105.patch.65db7d1cd704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24105#discussion_r107929330
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/direwolf/default.nix b/pkgs/applications/misc/direwolf/default.nix
> @@ -1,38 +1,43 @@
> [...]
> +    sha256 = "1x6vvl3fy70ic5pqvqsyr0bkqwim8m9jaqnm5ls8z8i66rwq23fg";
>    };
>  
>    buildInputs = [
> -    unzip alsaLib
> -  ];
> +    espeak perl python
> +  ] optional stdenv.isLinux alsaLib;

Does the updated version evaluate? Looks like a typo (missed `++` and I would probably put parentheses around `optional` call)
