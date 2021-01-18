From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tks: init at 1.0.32
Date: Mon, 18 Jan 2021 11:45:20 +0000
Message-ID: <69341.rc559508953@nixpkgs.nixlore.dev>
In-Reply-To: <69341.patch.b707da142553@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev> <69341.patch.b707da142553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341#discussion_r559508953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tks/default.nix b/pkgs/applications/office/tks/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Timekeeping sucks, TKS makes it suck less";
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ stdenv.lib.maintainers.l0b0 ];
> +  };

```suggestion
  meta = with lib; {
    description = "Timekeeping sucks, TKS makes it suck less";
    license = licenses.gpl3;
    platforms = platforms.linux;
    maintainers = [ maintainers.l0b0 ];
  };
```

gpl3Plus or gpl3Only?
