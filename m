From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel hacking on NixOS?
Date: Sat, 16 Apr 2016 09:10:26 +0000
Message-ID: <14721.c210778569@nixpkgs.nixlore.dev>
In-Reply-To: <14721@nixpkgs.nixlore.dev>
References: <14721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14721#issuecomment-210778569
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or to just build those modules:

```
make modules M=drivers/net/ethernet/mellanox/
sudo insmod drivers/net/ethernet/mellanox//mlx4/mlx4_en.ko
```

However, I get an error:

```
insmod: ERROR: could not insert module drivers/net/ethernet/mellanox//mlx4/mlx4_en.ko: Invalid module format
```

And in dmesg:

```
[232201.652452] mlx4_en: no symbol version for module_layout
```
