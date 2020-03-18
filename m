From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.lxd: init at 1.3.0
Date: Wed, 18 Mar 2020 21:28:39 +0000
Message-ID: <82861.rc394650182@nixpkgs.nixlore.dev>
In-Reply-To: <82861.patch.4bcdfdb7b815@nixpkgs.nixlore.dev>
References: <82861@nixpkgs.nixlore.dev> <82861.patch.4bcdfdb7b815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82861#discussion_r394650182
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/lxd/default.nix b/pkgs/applications/networking/cluster/terraform-providers/lxd/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  postBuild = "mv ../go/bin/terraform-provider-lxd{,_v${version}}";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/sl1pm4t/terraform-provider-lxd";
> +    description = "Terraform provider for lxd";
> +    platforms = platforms.linux;
> +    license = licenses.mpl20;
> +    maintainers = with maintainers; [ gila mic92 ];

I am not using lxd just now:

```suggestion
    maintainers = with maintainers; [ gila ];
```
