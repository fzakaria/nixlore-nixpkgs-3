From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modprobe can't load module: modules.dep missing on linuxManualConfig
Date: Mon, 14 May 2018 09:06:37 +0000
Message-ID: <40485.c388748241@nixpkgs.nixlore.dev>
In-Reply-To: <40485@nixpkgs.nixlore.dev>
References: <40485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40485#issuecomment-388748241
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The answer seems to be in the previous link: https://unix.stackexchange.com/questions/308870/how-to-load-compressed-kernel-modules-in-ubuntu since I can insmod the compressed module and do the other operations as listed by the op. Thus I tried to run depmod to fix the problem but then depmod seems to look at the wrong path
```
$ depmod 
depmod: ERROR: could not open directory /lib/modules/4.9.87: No such file or directory
depmod: FATAL: could not search modules: No such file or directory
```
