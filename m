From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Mon, 14 Oct 2019 12:07:29 +0000
Message-ID: <70980.c541638645@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-541638645
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out from https://github.com/NixOS/nixpkgs/issues/17808 I could explicitly enable `enablePython` flag, like this:
```nix
pkgs.libselinux.override { enablePython = true; }
```
Also you can find this flag [here](https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/pkgs/os-specific/linux/libselinux/default.nix) (please note it is supposed to be turned on by default), but it seems when I turn it on it doesn't do the thing I'd expect it to do. At least this gives me nothing (no python packages provided by `libselinux` nix package):
```bash
printf '%s\n' /nix/store/*libselinux* | perl -nE 'chomp; say if -d' | xargs -i find {} -name '*python*'
```
