From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quodlibet: 2.6.3 -> 3.9.1
Date: Thu, 02 Nov 2017 14:25:04 +0000
Message-ID: <29404.rc148547358@nixpkgs.nixlore.dev>
In-Reply-To: <29404.patch.aa548b424200@nixpkgs.nixlore.dev>
References: <29404@nixpkgs.nixlore.dev> <29404.patch.aa548b424200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29404#discussion_r148547358
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5512,6 +5512,8 @@ in {
>      buildInputs = with self; [ fudge_9 nose ];
>    };
>  
> +  faulthandler = if ! isPy3k then callPackage ../development/python-modules/faulthandler {} else throw "faulthandler is built into ${python.executable}";

This line is very long, I think it would be clearer as
```
faulthandler =
  if ! isPy3k
  then callPackage ../development/python-modules/faulthandler {}
  else throw "faulthandler is built into ${python.executable}";
```
