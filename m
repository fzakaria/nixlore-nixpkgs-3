From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Thu, 01 Sep 2022 12:36:49 +0000
Message-ID: <54707.c1234220710@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1234220710
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zseri 
> @MikiVanousek manually adding `/tmp` to `fileSystems` in `configuration.nix` maybe, and specifying the size explicitly as an option, e.g.
> 
> ```nix
> fileSystems."/tmp" = {
>   device = "tmpfs";
>   fsType = "tmpfs";
>   options = ["noatime" "nodev" "size=8G"];
> };
> ```
I put that in my configuration, but after reboot the size is again 1.9G:
```
Filesystem      Size  Used Avail Use% Mounted on
devtmpfs        190M     0  190M   0% /dev
tmpfs           1.9G     0  1.9G   0% /dev/shm
tmpfs           947M  4.1M  943M   1% /run
tmpfs           1.9G  384K  1.9G   1% /run/wrappers
/dev/sda2       453G   78G  353G  19% /
tmpfs           1.9G     0  1.9G   0% /tmp
/dev/sda1       500M  369M  131M  74% /boot
tmpfs           379M     0  379M   0% /run/user/1000
```
