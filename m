From: "gbuisson" <gbuisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jackett is broken: Incorrect Mono Version
Date: Mon, 10 Sep 2018 07:18:38 +0000
Message-ID: <46371.c419812713@nixpkgs.nixlore.dev>
In-Reply-To: <46371@nixpkgs.nixlore.dev>
References: <46371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46371#issuecomment-419812713
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre it seems to be 0.9.41, this is what I get from unstable:

```bash
[gbuisson@home:~]$ nix-env -qaP 'jackett' --description
nixos.jackett  jackett-0.9.41  API Support for your favorite torrent trackers.
```

```bash
[gbuisson@home:~]$ systemctl cat jackett
# /nix/store/41251550mp74117x7g7ll1878bdk59yq-unit-jackett.service/jackett.service
[Unit]
After=network.target
Description=Jackett

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/78yiqfgzz2b32pn391najl1k1jqch2hf-glibc-locales-2.27>
Environment="PATH=/nix/store/wm8va53fh5158ipi0ic9gir64hrvqv1z-coreutils-8.29/bin:/nix/stor>
Environment="TZDIR=/nix/store/qh0473bw25p2nciwmvc24dwamc920485-tzdata-2018e/share/zoneinfo"


ExecStart=/nix/store/zq9a8fgxfvqsdk0m5kwrg0hf9mxl6xij-jackett-0.9.41/bin/Jackett
ExecStartPre=/nix/store/6kn9xp42kg4xna7q0arm2lpph443773d-unit-script-jackett-pre-start
Group=jackett
PermissionsStartOnly=true
Restart=on-failure
Type=simple
User=jackett
```

```bash
[gbuisson@home:~]$ cat /nix/store/zq9a8fgxfvqsdk0m5kwrg0hf9mxl6xij-jackett-0.9.41/bin/Jackett
#! /nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/9c9vryq51hlw0jr8ddk2yk1qvkaq0vl2-curl-7.61.0/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
exec "/nix/store/sl33khwmbrhkrwz07xnysrkxpm3c1zig-mono-5.0.1.1/bin/mono"  /nix/store/zq9a8fgxfvqsdk0m5kwrg0hf9mxl6xij-jackett-0.9.41/share/jackett-0.9.41/JackettConsole.exe "${extraFlagsArray[@]}" "$@"
```
