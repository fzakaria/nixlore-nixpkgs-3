From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Tue, 23 Jun 2020 23:42:21 +0000
Message-ID: <73725.c648483718@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-648483718
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvanlaar it is in the `out` output of the fontconfig package. However, it will not be applicable directly since it points to `/etc`. You will need to replace `<include ignore_missing="yes">/etc/fonts/2.11/conf.d</include>` by `<include ignore_missing="yes">${fontconfig}/etc/fonts/conf.d</include>`, where `${fontconfig}` is the path to the fontconfig package. Here is a nix file for building the `fonts.conf`:
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.runCommand "fonts.conf" {} ''
  sed 's#<include ignore_missing="yes">/etc/fonts/${pkgs.fontconfig.configVersion}/conf.d</include>#<include ignore_missing="yes">${pkgs.fontconfig.out}/etc/fonts/conf.d</include>#g' '${pkgs.fontconfig.out}/etc/fonts/fonts.conf' > $out
''
```
However, these fontconfig warnings are likely not what is causing freecad not to start, so using a correct fontconfig file will not help much but silence them.
