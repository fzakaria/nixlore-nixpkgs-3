From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint: added a fork for Lenovo ThinkPad
Date: Wed, 15 May 2019 19:15:39 +0000
Message-ID: <61546.rc284410603@nixpkgs.nixlore.dev>
In-Reply-To: <61546.patch.394b43f1fd8a@nixpkgs.nixlore.dev>
References: <61546@nixpkgs.nixlore.dev> <61546.patch.394b43f1fd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61546#discussion_r284410603
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,14 +1,19 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://gitlab.freedesktop.org/libfprint/libfprint/uploads/82ba3cef5bdf72997df711eacdb13c0f/libfprint-${version}.tar.xz";
> -    sha256 = "16r4nl40y0jri57jiqmdz4s87byblx22lbhyvqpljd6mqm5rg187";
> -  };
> +  src = fetchurl (
> +    if thinkpad then {
> +      url = "https://github.com/3v1n0/libfprint/archive/V_0_99_0.tar.gz";  # how to transform 0.99.0 into 0_99_0?

```suggestion
      url = "https://github.com/3v1n0/libfprint/archive/V_${stdenv.lib.replaceStrings ["."] ["_"] version}.tar.gz";
```
