From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hdbscan: fix build by applying upstream patch
Date: Sun, 16 Jun 2019 20:25:03 +0000
Message-ID: <63232.rc294098920@nixpkgs.nixlore.dev>
In-Reply-To: <63232.patch.2be7ccf2a34c@nixpkgs.nixlore.dev>
References: <63232@nixpkgs.nixlore.dev> <63232.patch.2be7ccf2a34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63232#discussion_r294098920
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -17,6 +18,14 @@ buildPythonPackage rec {
>      sha256 = "263e9f34db63eec217d50f2ca3e65049c065775dc4095b5ee817824cd2b5b51b";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Fix Tests. Drop in release >0.8.20
    (fetchpatch {
```
