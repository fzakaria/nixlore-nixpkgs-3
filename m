From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.libvirt: 0.5.1 -> 0.6.1
Date: Mon, 02 Mar 2020 10:40:21 +0000
Message-ID: <81497.rc386316158@nixpkgs.nixlore.dev>
In-Reply-To: <81497.patch.c1b5cfe26783@nixpkgs.nixlore.dev>
References: <81497@nixpkgs.nixlore.dev> <81497.patch.c1b5cfe26783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81497#discussion_r386316158
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix b/pkgs/applications/networking/cluster/terraform-providers/libvirt/default.nix
> @@ -19,15 +19,15 @@
> [...]
>    goPackagePath = "github.com/dmacvicar/terraform-provider-libvirt";
>  
>    src = fetchFromGitHub {
>      owner = "dmacvicar";
>      repo = "terraform-provider-libvirt";
>      rev = "v${version}";
> -    sha256 = "0shnj5byqj3qzyqniiy1dcygd8xw1h2bx9z6mgcydw8k64fkm4bw";
> +    sha256 = "1lbxz75yi0vkay3iza07bbm3x3rdx54fzqsjs41xbcpihxap1fiz";

I get a different checksum here using nixpkgs-review:

```
nix-shell -p terraform-providers.libvirt
these derivations will be built:
  /nix/store/0g71whp3rzsqlxj8010mjwpppdwc70q7-source.drv
  /nix/store/mqp2mcags9np697f8m6936lc39p89cs5-terraform-provider-libvirt-0.6.1.drv
building '/nix/store/0g71whp3rzsqlxj8010mjwpppdwc70q7-source.drv'...

trying https://github.com/dmacvicar/terraform-provider-libvirt/archive/v0.6.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   144  100   144    0     0   1241      0 --:--:-- --:--:-- --:--:--  1241
100 21.2M    0 21.2M    0     0  8849k      0 --:--:--  0:00:02 --:--:--  9.9M
unpacking source archive /build/v0.6.1.tar.gz
hash mismatch in fixed-output derivation '/nix/store/a147nzk43kk7rzcda5gcay8kzxrgakmb-source':
  wanted: sha256:1lbxz75yi0vkay3iza07bbm3x3rdx54fzqsjs41xbcpihxap1fiz
  got:    sha256:1l2n97nj6g44n7bhnbjwmv36xi6754p4iq2qnpkdh39x4384a0zz
cannot build derivation '/nix/store/mqp2mcags9np697f8m6936lc39p89cs5-terraform-provider-libvirt-0.6.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mqp2mcags9np697f8m6936lc39p89cs5-terraform-provider-libvirt-0.6.1.drv' failed
```
