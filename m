From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [wip] kernel: attempt to rerun unpackPhase if sthg fishy (e.g. buildRoot unset)
Date: Mon, 13 Nov 2017 10:18:51 +0000
Message-ID: <31463.c343874227@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463#issuecomment-343874227
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on a nix build but I don't think it works. buildRoot seems to be useful mostly to grab the config but I don't fully grasp where/when the config is generated, only related link https://github.com/NixOS/nixpkgs/issues/14721. Isn't it possible to defer the config generation or reregenerate it if it can't be found ? that would solve my problem and kinda makes sense. I would expect the kernel configurePhase to generate it (while it does nothing now)

```
$ls -la ~/mptcp2/build
-rw-r--r--  1 teto users 187139 11-14 04:04 .config
lrwxrwxrwx  1 teto users     75 11-14 04:04 .config.old -> /nix/store/wbsb0m2m3s091m59bgnhkvsbczz1czg1-linux-config-4.9.60-mptcp_v0.93
```


```
applying patch /nix/store/h4c3bag6lv3y47sbx83339xnalmlmdmg-modinst-arg-list-too-long.patch
patching file scripts/Makefile.modinst
configuring
'/home/teto/mptcp2/build/.config' -> '/nix/store/wbsb0m2m3s091m59bgnhkvsbczz1czg1-linux-config-4.9.60-mptcp_v0.93'
make[1] : on entre dans le répertoire « /home/teto/mptcp2/build »
  HOSTCC  scripts/basic/fixdep
  GEN     ./Makefile
  HOSTCC  scripts/kconfig/conf.o
  SHIPPED scripts/kconfig/zconf.tab.c
  SHIPPED scripts/kconfig/zconf.lex.c
  SHIPPED scripts/kconfig/zconf.hash.c
  HOSTCC  scripts/kconfig/zconf.tab.o
  HOSTLD  scripts/kconfig/conf
scripts/kconfig/conf  --oldconfig Kconfig
#
# configuration written to .config
#
make[1] : on quitte le répertoire « /home/teto/mptcp2/build »
make[1] : on entre dans le répertoire « /home/teto/mptcp2/build »
  GEN     ./Makefile
```
