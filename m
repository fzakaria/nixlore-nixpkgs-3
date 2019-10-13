From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testdisk: deduplicating testdisk/photorec
Date: Sun, 13 Oct 2019 09:41:42 +0000
Message-ID: <69945.rc334270565@nixpkgs.nixlore.dev>
In-Reply-To: <69945.rc334269579@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev> <69945.rc334269579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945#discussion_r334270565
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6409,7 +6409,7 @@ in
>  
>    termplay = callPackage ../tools/misc/termplay { };
>  
> -  testdisk-photorec = callPackage ../tools/system/testdisk-photorec { };
> +  testdisk-photorec = throw "This package was a duplicate, please use testdisk or testdisk-qt instead";

@vcunat: Thanks for the pointer, I was actually not aware of this additional mechanism. Done.
