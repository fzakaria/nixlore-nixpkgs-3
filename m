From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services/printing/cupsd.nix is broken: fails to wire in (correctly installed) ghostscript
Date: Mon, 23 Jan 2017 16:35:38 +0000
Message-ID: <22062.c274539590@nixpkgs.nixlore.dev>
In-Reply-To: <22062@nixpkgs.nixlore.dev>
References: <22062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22062#issuecomment-274539590
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3. the wrong `PATH` from `envp[22]` is the one coming from `/etc/cupsd/cupsd.conf`:
```
[root@andromedae:~]# grep PATH /etc/cups/cupsd.conf
SetEnv PATH /nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/lib/cups/filter:/nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/bin
[root@andromedae:~]# ls -l /nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/bin
ls: cannot access '/nix/store/wbmc1rslpm6dvja8nihhw3khkc5yrci3-cups-progs/bin': No such file or directory
```
4. the correct `cupsd.conf` is the one written by `cupsd.nix`:
```
  cupsdFile = writeConf "cupsd.conf" ''
    ${concatMapStrings (addr: ''
      Listen ${addr}
    '') cfg.listenAddresses}
    Listen /var/run/cups/cups.sock

    SetEnv PATH /var/lib/cups/path/lib/cups/filter:/var/lib/cups/path/bin

    DefaultShared ${if cfg.defaultShared then "Yes" else "No"}

    Browsing ${if cfg.browsing then "Yes" else "No"}

    WebInterface ${if cfg.webInterface then "Yes" else "No"}

    ${cfg.extraConf}
  '';
```
..it is the "good one" with respect to `gs` availability, because:
```
deepfire@andromedae:~$ ls -l /var/lib/cups/path/bin/gs
lrwxrwxrwx 1 root root 67 Jan  1  1970 /var/lib/cups/path/bin/gs -> /nix/store/n8gbcd55acmhzl1yg12na0ag0rzv68xv-ghostscript-9.20/bin/gs
```
