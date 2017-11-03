From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abiword: 3.0.1 -> 3.0.2
Date: Fri, 03 Nov 2017 18:57:48 +0000
Message-ID: <31194.rc148868328@nixpkgs.nixlore.dev>
In-Reply-To: <31194.patch.da793b2c86ec@nixpkgs.nixlore.dev>
References: <31194@nixpkgs.nixlore.dev> <31194.patch.da793b2c86ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31194#discussion_r148868328
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
> @@ -5,15 +5,19 @@
> [...]
> +    url = "http://www.abisource.com/downloads/abiword/${version}/source/${name}.tar.gz";
> +    sha256 = "08imry821g81apdwym3gcs4nss0l9j5blqk31j5rv602zmcd9gxg";
>    };
>  
>    enableParallelBuilding = true;
>  
> +  patches = [
> +    (fetchurl { url = https://gist.github.com/ylwghst/b28ef051980f41aca56df7a8affd9526/raw/; sha256 = "02p8kz02xm1197zcpzjs010mna9hxsbq5lwgxr8b7qhh9yxja7al"; })

I think we'd prefer this patch be in nixpkgs, than just in your gists.
