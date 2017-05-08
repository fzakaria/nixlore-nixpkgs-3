From: "javier-martinez-palmer" <javier-martinez-palmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Mon, 08 May 2017 20:59:11 +0000
Message-ID: <25619.c299989158@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-299989158
X-GitHub-Login: javier-martinez-palmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, not sure if I did it right, most documentation seems to be outdated, but among other blogs and documentation I found this https://nixos.org/wiki/Python
Those are the packages I have installed when I run `nix-env -q`:
```
imagemagick-6.9.7-6
nix-1.11.9
nss-cacert-3.30
p7zip-16.02
python-2.7.13
qt-4.8.7
```
( qt-4.8.7 should not be needed, probably is detected as dependency already but I installed it just in case  ) 
When I do `nix-env -qaP | grep pyside` I get this :
```
nixpkgs.pysideApiextractor                                     pyside-apiextractor-0.10.10
nixpkgs.pysideGeneratorrunner                                  pyside-generatorrunner-0.6.16
nixpkgs.python27Packages.pyside                                python2.7-pyside-1.2.4
nixpkgs.python27Packages.pysideShiboken                        python2.7-pyside-shiboken-1.2.4
nixpkgs.python27Packages.pysideTools                           python2.7-pyside-tools-0.2.15
```

but as said, if I do `nix-env -i python2.7-pyside` or `nix-env -i python2.7-pyside-1.2.4` doesnt work...
