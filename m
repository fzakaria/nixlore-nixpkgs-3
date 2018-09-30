From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Sun, 30 Sep 2018 01:03:10 +0000
Message-ID: <47542.c425685470@nixpkgs.nixlore.dev>
In-Reply-To: <47542@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#issuecomment-425685470
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox-review pr 47542 on NixOS
```
...
gdb_main.c: In function 'gdb_main_loop':
gdb_main.c:157:16: error: this statement may fall through [-Werror=implicit-fallthrough=]
    single_step = true;
                ^
gdb_main.c:159:3: note: here
   case 'c': /* 'c [addr]': Continue [at addr] */
   ^~~~
gdb_main.c:167:16: error: this statement may fall through [-Werror=implicit-fallthrough=]
    single_step = false;
                ^
gdb_main.c:169:3: note: here
   case '?': { /* '?': Request reason for target halt */
   ^~~~
%% bus_spi.c
cc1: all warnings being treated as errors
make: *** [Makefile:71: gdb_main.o] Error 1
%% piniobox.c
...
builder for '/nix/store/cc4pdza1zrk0izxbnqcgrjb19yl8zi0f-blackmagic-1.6.1.drv' failed with exit code 2             
error: build of '/nix/store/5pzgcm2wma2lviibja7km4w3szciw13v-inav-2.0.0-rc2.drv', '/nix/store/cc4pdza1zrk0izxbnqcgrjb19yl8zi0f-blackmagic-1.6.1.drv', '/nix/store/xmir01cxxamlpqslgp4p9cgfg643q9c7-betaflight-3.4.0-rc4.drv', '/nix/store/y4m4a0s68bqzwlwl5w55h13jhrqidkgf-axoloti-1.0.12-1.drv', '/nix/store/y6g3l860w20spam79a8hgnny1mxdpb1y-opentx-2.2.1.drv' failed
```
