From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: port to Meson
Date: Mon, 22 Apr 2019 10:08:58 +0000
Message-ID: <59916.rc277255445@nixpkgs.nixlore.dev>
In-Reply-To: <59916.rc277203122@nixpkgs.nixlore.dev>
References: <59916@nixpkgs.nixlore.dev> <59916.rc277203122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59916#discussion_r277255445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -63,31 +55,45 @@ in stdenv.mkDerivation rec {
> [...]
> +    # We are replacing the variables in postPatch since substituteAll does not support
> +    # placeholders.
> +    ./fix-docs-build.patch
>    ];
>  
>    buildInputs = [
> -    systemd libuuid polkit ppp libndp curl
> +    systemd libselinux audit libpsl libuuid polkit ppp libndp curl

I usually try to have the largest broadest set of features that builds and there is some interest in SELinux in Nix. It does not really affect closure size much (Δ < 1M) but if there are some downsides we can remove it, sure.
```
meson + selinux: 403727760
meson:           403141328
autotools:       413526024
```
