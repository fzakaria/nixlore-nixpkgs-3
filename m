From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: Upgrading fails with "The bootloader cannot find the proper kernel image."
Date: Tue, 30 Oct 2018 19:43:55 +0000
Message-ID: <49399.c434442338@nixpkgs.nixlore.dev>
In-Reply-To: <49399@nixpkgs.nixlore.dev>
References: <49399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49399#issuecomment-434442338
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log from Hydra for that path has bunch of failures:
````
  CC [M]  net/6lowpan/nhc_routing.o
make[5]: *** Deleting file 'drivers/base/power/wakeup.o'
make[4]: *** Deleting file 'net/bluetooth/hci_core.o'
make[4]: *** [../scripts/Makefile.build:306: net/batman-adv/translation-table.o] Terminated
make[5]: *** [../scripts/Makefile.build:305: net/bluetooth/rfcomm/tty.o] Terminated
make[5]: *** Deleting file 'sound/i2c/other/ak4113.o'
make[5]: *** Deleting file 'sound/i2c/other/ak4114.o'
make[4]: *** Deleting file 'fs/fscache/fsdef.o'
make[4]: *** [../scripts/Makefile.build:305: fs/f2fs/file.o] Terminated
make[5]: *** Deleting file 'sound/firewire/dice/dice-proc.o'
make[4]: *** [../scripts/Makefile.build:305: kernel/trace/trace_kprobe.o] Terminated
make[4]: *** [../scripts/Makefile.build:305: fs/btrfs/inode.o] Terminated
make[4]: *** Waiting for unfinished jobs....
...
make[3]: *** Deleting file 'scripts/kconfig/zconf.tab.o'
gcc: internal compiler error: Terminated (program as)
Please submit a full bug report,
with preprocessed source if appropriate.
make[3]: *** [scripts/Makefile.host:107: scripts/kconfig/zconf.tab.o] Terminated
make[2]: *** [/nix/store/8f62wlph7hzx14m4rcmw5izkg181rngb-linux-4.19-dev/lib/modules/4.19.0/source/Makefile:539: syncconfig] Terminated
/nix/store/8f62wlph7hzx14m4rcmw5izkg181rngb-linux-4.19-dev/lib/modules/4.19.0/source/Makefile:595: include/config/auto.conf: No such file or directory
make[1]: *** [/nix/store/8f62wlph7hzx14m4rcmw5izkg181rngb-linux-4.19-dev/lib/modules/4.19.0/source/Makefile:635: include/config/auto.conf] Terminated
````
No idea why that happened or why the build still succeeded.
