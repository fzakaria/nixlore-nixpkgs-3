From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-headers: Improve derivation, removing cross arg
Date: Wed, 23 Aug 2017 19:42:59 +0000
Message-ID: <28519.rc134851235@nixpkgs.nixlore.dev>
In-Reply-To: <28519.patch.791ce593ce06@nixpkgs.nixlore.dev>
References: <28519@nixpkgs.nixlore.dev> <28519.patch.791ce593ce06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28519#discussion_r134851235
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12666,7 +12664,6 @@ with pkgs;
>    uclibc = callPackage ../os-specific/linux/uclibc { };
>  
>    uclibcCross = lowPrio (callPackage ../os-specific/linux/uclibc {
> -    inherit (buildPackages) linuxHeaders;

Now that its built in the same stage.
