From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: init
Date: Sat, 22 Aug 2020 06:37:45 +0000
Message-ID: <86807.rc475054646@nixpkgs.nixlore.dev>
In-Reply-To: <86807.patch.38aadfbbad49@nixpkgs.nixlore.dev>
References: <86807@nixpkgs.nixlore.dev> <86807.patch.38aadfbbad49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86807#discussion_r475054646
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p $out/bin
> +    cp src/vhd2vl $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "VHDL to Verilog converter";
> +    homepage = "https://github.com/ldoolitt/vhd2vl";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```

`gpl2` is deprecated, please use `gpl2Only` or `gpl2Plus`. The source files have the *or later* wording.
