From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: 0.4.5 -> 0.6.5
Date: Sun, 29 Oct 2017 18:25:08 +0000
Message-ID: <30352.rc147589637@nixpkgs.nixlore.dev>
In-Reply-To: <30352.patch.2b77d471eeb9@nixpkgs.nixlore.dev>
References: <30352@nixpkgs.nixlore.dev> <30352.patch.2b77d471eeb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30352#discussion_r147589637
X-GitHub-Login: jtojnar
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

The files should be in the same relative path. You can replace the whole `fixupPhase` with `moveToOutput share/devhelp/books $devdoc` but it would be best to put it in the [setuphook](https://github.com/NixOS/nixpkgs/blob/6bbc3a0b245ccf392a8ddbce41b372c17409f0e9/pkgs/build-support/setup-hooks/multiple-outputs.sh#L137).
