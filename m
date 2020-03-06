From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Fri, 06 Mar 2020 18:36:46 +0000
Message-ID: <81835.rc389073345@nixpkgs.nixlore.dev>
In-Reply-To: <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.patch.cedb58102ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r389073345
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "BASEDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
> +  ];
> +
> +  buildFlags = [ "modules" ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/louistakepillz/r8125;
> +    downloadPage = https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software;

```suggestion
    downloadPage = "https://www.realtek.com/en/component/zoo/category/network-interface-controllers-10-100-1000m-gigabit-ethernet-pci-express-software";
```
