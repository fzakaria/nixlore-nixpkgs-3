From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: coinomi
Date: Fri, 02 Aug 2019 16:12:31 +0000
Message-ID: <65799.c517759139@nixpkgs.nixlore.dev>
In-Reply-To: <65799@nixpkgs.nixlore.dev>
References: <65799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65799#issuecomment-517759139
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick test and their Binary won't run on my machine:

```sh
stanislas@nixpsla ~/Downloads> wget https://binaries.coinomi.com/desktop/coinomi-wallet-1.0.11-linux64.tar.gz
--2019-08-02 18:10:04--  https://binaries.coinomi.com/desktop/coinomi-wallet-1.0.11-linux64.tar.gz
Resolving binaries.coinomi.com (binaries.coinomi.com)... 78.140.178.148, 206.54.163.134, 88.85.80.150
Connecting to binaries.coinomi.com (binaries.coinomi.com)|78.140.178.148|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 123400957 (118M) [application/x-tar]
Saving to: ‘coinomi-wallet-1.0.11-linux64.tar.gz’

coinomi-wallet-1.0.11-linux64.tar.gz            100%[=====================================================================================================>] 117,68M  1,14MB/s    in 81s     

2019-08-02 18:11:25 (1,46 MB/s) - ‘coinomi-wallet-1.0.11-linux64.tar.gz’ saved [123400957/123400957]

stanislas@nixpsla ~/Downloads> tar xaf coinomi-wallet-1.0.11-linux64.tar.gz
stanislas@nixpsla ~/Downloads> cd Coinomi/
stanislas@nixpsla ~/D/Coinomi> ./Coinomi
Failed to execute process './Coinomi'. Reason:
The file './Coinomi' does not exist or could not be executed.
stanislas@nixpsla ~/D/Coinomi> ll
drwxr-xr-x    - stanislas users  2 août  18:11 jre/
.rwxr--r--  86k stanislas users 11 juil.  9:36 Coinomi*
.rw-r--r--  79M stanislas users 11 juil.  9:34 coinomi-wallet-linux64.jar
.rw-r--r--  188 stanislas users 11 juil.  9:36 coinomi-wallet.desktop
.rw-r--r--  141 stanislas users 11 juil.  9:36 config.json
.rw-r--r-- 281k stanislas users  2 janv. 23:57 icons.icns
stanislas@nixpsla ~/D/Coinomi> file Coinomi
Coinomi: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=b66a5b80c86e626aa41006e4719afcf199a483d6, with debug_info, not stripped
```

It should work out of the box though: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=coinomi-desktop
