From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: dont inconditionnally include glibc
Date: Wed, 01 Jul 2020 22:04:18 +0000
Message-ID: <44538.rc448639935@nixpkgs.nixlore.dev>
In-Reply-To: <44538.patch.da6e08b41b12@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev> <44538.patch.da6e08b41b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538#discussion_r448639935
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -61,6 +52,8 @@ while (( "$n" < "$nParams" )); do
>          isCpp=1
>      elif [ "$p" = -nostdlib ]; then
>          isCpp=-1
> +    elif [ "$p" = -nolibc ]; then

I have not checked this flag yet, but I give it a go in my PR.
