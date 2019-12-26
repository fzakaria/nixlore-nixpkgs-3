From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Thu, 26 Dec 2019 05:16:56 +0000
Message-ID: <76185.rc361369771@nixpkgs.nixlore.dev>
In-Reply-To: <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361369771
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/bin
> +    cp xow $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/medusalix/xow";
> +    description = "Linux driver for the Xbox One wireless dongle";
> +    license = licenses.gpl2;

Looking at the source code:

```suggestion
    license = licenses.gpl2Plus;
```

Unfortunately, GitHub only shows what the attached license file contains, not the actual license.
