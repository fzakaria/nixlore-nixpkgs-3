From: "frigatefreedom" <frigatefreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: small \No fix for babel-russian
Date: Sun, 29 Jan 2017 09:26:18 +0000
Message-ID: <22254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22254
X-GitHub-Login: frigatefreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We have one regression in babel-russian:

ftp://sunsite.icm.edu.pl/pub/CTAN/macros/latex/contrib/babel-contrib/russian/russianb.pdf
> The macro \No is removed since the Cyrillic number sign is available
> on keyboard and can also be typed using the \textnumero macro.

Thats why some old documents created with use of eskdx packgages can not compile.

#Patch

There is patch for russianb.dtx located at babel-russian.source/source/generic/ called No-patch, but I dont know, how to add it to texlive.combine. 
[No-patch.tar.gz](https://github.com/NixOS/nixpkgs/files/737403/No-patch.tar.gz)
Patch adds string "\DeclareRobustCommand{\No}{\ifmmode{\nfss@text{\textnumero}}\else\textnumero\fi} ".
@vcunat

Source file: http://lipa.ms.mff.cuni.cz/~cunav5am/nix/texlive-2016/babel-russian.source.tar.xz

## Technical details

* System: NixOS: 17.03pre99626.f1ba2c8 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22254
