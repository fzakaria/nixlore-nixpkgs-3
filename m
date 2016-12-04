From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hp-setup is broken
Date: Sun, 04 Dec 2016 06:26:25 +0000
Message-ID: <20438.c264687157@nixpkgs.nixlore.dev>
In-Reply-To: <20438@nixpkgs.nixlore.dev>
References: <20438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20438#issuecomment-264687157
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not work for me. I did

```
nix-env  -f https://github.com/NixOS/nixpkgs/archive/787d61d5c712ef3f63d779d1d88b6b805e827c82.tar.gz -iA hplipWithPlugin && hp-setup
```
and although I can discover my printer by typing in the IP manually, it then needs to download a plugin binary and the recommended option fails with `error: GPG command not found`. I tried to download the plugin manually from https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/ but that doesn't work either when I run hp-plugin (pasted below is the error I get when I try to make it use the downloaded file directly):

```Downloading plug-in from: file:///home/l/hplip-3.16.5-plugin.run
sh: lsb_release: command not found
warning:  distro is not found in AUTH_TYPES                                                                                                                                     100%error: Failed to open URL: file:///home/l/hplip-3.16.5-plugin.run.asc
error: Plug-in GPG file [file:///home/l/hplip-3.16.5-plugin.run.asc] download failed.
Creating directory plugin_tmp
Verifying archive integrity... All good.
Uncompressing HPLIP 3.16.5 Plugin Self Extracting Archive................................................
/home/l/.hplip/hplip-3.16.5-plugin.run: ./hplip-plugin-install: /bin/bash: bad interpreter: No such file or directory
error: Python gobject/dbus may be not installed                                                                                                                                   error: Plug-in install failed
```
