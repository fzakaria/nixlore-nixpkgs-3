From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linearmouse: fix code signature and upgrade to 0.13.0
Date: Mon, 14 Dec 2026 15:44:44 +0000
Message-ID: <599877.rc4915690583@nixpkgs.nixlore.dev>
In-Reply-To: <599877.patch.cbb84175bdda@nixpkgs.nixlore.dev>
References: <599877@nixpkgs.nixlore.dev> <599877.patch.cbb84175bdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599877#discussion_r4915690583
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214154444.0Vcm7A9dJnLKwUrdk_FU5xqfdQwtsn3ERZA5vi0w3nc@z>

> diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
> @@ -10,16 +10,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    hash = "sha256-r/UPPIGM7VpOIqYXTIcuMiN5fUMmP+ZH1/lV+b4Pzzw=";
> +    hash = "sha256-YJJ21dt5h0A0yUaaTrVszebtb9AcUkBPQf1LSTBCeJs=";
>    };
>  
>    # linearmouse is apfs for some reason and undmg doesnt support that lol
>    nativeBuildInputs = [ _7zz ];
> -  unpackCmd = "7zz x $curSrc";
> +  unpackCmd = "7zz x '-xr!*:com.apple.*' $curSrc";

```suggestion
```

You can just drop this line and the `_7zz` setup hook will take care of it as of https://github.com/NixOS/nixpkgs/pull/562093
