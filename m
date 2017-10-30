From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Mon, 30 Oct 2017 08:46:53 +0000
Message-ID: <30352.rc147641493@nixpkgs.nixlore.dev>
In-Reply-To: <30352.rc147589637@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.rc147589637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r147641493
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -1,24 +1,33 @@
> [...]
>  
>    doCheck = true;
>  
>    checkPhase = "./httpseverywhere_test";
>  
> +  outputs = [ "out" "devdoc" ];
> +
> +  fixupPhase = ''

doesn't it [automatically remove `devdoc`](https://github.com/NixOS/nixpkgs/blob/6bbc3a0b245ccf392a8ddbce41b372c17409f0e9/pkgs/build-support/setup-hooks/multiple-outputs.sh#L41)
