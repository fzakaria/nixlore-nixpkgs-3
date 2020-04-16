From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Thu, 16 Apr 2020 09:23:05 +0000
Message-ID: <65469.rc409410583@nixpkgs.nixlore.dev>
In-Reply-To: <65469.patch.de2bbcd17112@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev> <65469.patch.de2bbcd17112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#discussion_r409410583
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_3_80/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +      cd ppd;
> +      ./autogen.sh --prefix=$out --program-suffix=$pr
> +      make clean;
> +      make;
> +      make install;
> +
> +      cd ../cnijfilter;
> +      ./autogen.sh --prefix=$out --program-suffix=$pr --enable-libpath=/var/lib/cups/path/lib/bjlib --enable-binpath=$out/bin;

```suggestion
      ./autogen.sh --prefix=$out --program-suffix=$pr --enable-libpath=$out/lib/bjlib --enable-binpath=$out/bin;
```
