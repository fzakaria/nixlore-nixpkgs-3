From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmvs: init at current master
Date: Thu, 11 May 2017 14:21:55 +0000
Message-ID: <25672.rc116002910@nixpkgs.nixlore.dev>
In-Reply-To: <25672.rc116000864@nixpkgs.nixlore.dev>
References: <25672@nixpkgs.nixlore.dev> <25672.rc116000864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25672#discussion_r116002910
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vcg/default.nix b/pkgs/development/libraries/vcg/default.nix
> @@ -14,7 +14,11 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/include
>      cp -r vcg wrap $out/include
> -    find $out -name \*.h -exec sed -i 's,<eigenlib/,<eigen3/,g' {} \;
> +    find $out -name \*.h -exec sed -i"" \

https://unix.stackexchange.com/questions/36795/find-sed-search-and-replace

"In the BSD implementation of sed the -i flag needs an argument: the extension of a backup file. For example with -i .bak the command would backup file1.txt as file1.txt.bak first before performing the replacement in the original file. Using an empty argument '' means to not use a backup file, which seems to be what you want."
