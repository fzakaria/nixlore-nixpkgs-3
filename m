From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavpack: Vulnerability roundup 71
Date: Tue, 09 Jul 2019 22:20:16 +0000
Message-ID: <64372.rc301817872@nixpkgs.nixlore.dev>
In-Reply-To: <64372.patch.2b86df786d38@nixpkgs.nixlore.dev>
References: <64372@nixpkgs.nixlore.dev> <64372.patch.2b86df786d38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64372#discussion_r301817872
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wavpack/default.nix b/pkgs/development/libraries/wavpack/default.nix
> @@ -13,6 +13,44 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/dbry/WavPack/commit/26cb47f99d481ad9b93eeff80d26e6b63bbd7e15.patch";
> +      name = "CVE-2018-10536-CVE-2018-10537.patch";
> +      sha256 = "0s0fyycd4x7pw4vl1yp2vp4zrlk04j85idvnxz5h96fj6196anw6";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/dbry/WavPack/commit/6f8bb34c2993a48ab9afbe353e6d0cff7c8d821d.patch";
> +      name = "CVE-2018-10538-CVE-2018-10539VE-2018-10540.patch";

Typo?
```suggestion
      name = "CVE-2018-10538-CVE-2018-10539-CVE-2018-10540.patch";
```
