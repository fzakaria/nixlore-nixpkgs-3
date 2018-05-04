From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while starting bluetooth service
Date: Fri, 04 May 2018 06:59:41 +0000
Message-ID: <39937.c386519751@nixpkgs.nixlore.dev>
In-Reply-To: <39937@nixpkgs.nixlore.dev>
References: <39937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39937#issuecomment-386519751
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, this line is your problem:
```
May 03 19:40:56 hp-desktop systemd[5077]: bluetooth-device.service: Failed at step EXEC spawning /nix/store/pqd75laa0x4ykplyda1ys7w3lk044mpn-bluez-5.49/bin/hciconfig: No such file or directory
```

i have  the same bluetooth-derivtion, and when i looked it up,the executable you called is missing:
```
dirname /nix/store/*-bluez*/bin
/nix/store/pqd75laa0x4ykplyda1ys7w3lk044mpn-bluez-5.49

ls -alh /nix/store/*-bluez*/bin
total 1.9M
dr-xr-xr-x 1 root root  178 Jan  1  1970 .
dr-xr-xr-x 1 root root   50 Jan  1  1970 ..
-r-xr-xr-x 1 root root 207K Jan  1  1970 bccmd
-r-xr-xr-x 1 root root  84K Jan  1  1970 bluemoon
-r-xr-xr-x 1 root root 250K Jan  1  1970 bluetoothctl
lrwxrwxrwx 1 root root   31 Jan  1  1970 bluetoothd -> ../libexec/bluetooth/bluetoothd
-r-xr-xr-x 1 root root  78K Jan  1  1970 btattach
-r-xr-xr-x 1 root root 766K Jan  1  1970 btmon
-r-xr-xr-x 1 root root  18K Jan  1  1970 hex2hcd
-r-xr-xr-x 1 root root 106K Jan  1  1970 l2ping
-r-xr-xr-x 1 root root 124K Jan  1  1970 l2test
-r-xr-xr-x 1 root root 116K Jan  1  1970 mpris-proxy
lrwxrwxrwx 1 root root   26 Jan  1  1970 obexd -> ../libexec/bluetooth/obexd
-r-xr-xr-x 1 root root 159K Jan  1  1970 rctest
```

maybe you can use another one of the bluez-tools? look here: https://wiki.archlinux.org/index.php/Bluetooth#Shell_command_is_missing_from_bluez-utils
