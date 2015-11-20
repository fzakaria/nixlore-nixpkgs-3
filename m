From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 18:05:42 +0000
Message-ID: <11156.c158477505@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158477505
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New syntax:
``` nix
with import <nixpkgs> {};
with dockerTools;

rec {
  image1 = mkTarball { drv = bash; };
  layeredImage1 = build { name = "bash"; addTarball = image1; };
  image2 = mkTarball { drv = python; };
  image3 = mkTarball { drv = perl; };
  bash-python = build { name = "bash-python"; fromImage = layeredImage1; addTarball = image2; };
  bash-python-perl = build { name = "bash-python-perl"; fromImage = bash-python; addTarball = image3; };

  just-python = build { name = "just-python"; config = { Cmd = [ "${python}/bin/${python.executable}" ]; }; };
}
```
But now we also support arbitrary config and its dependencies! Look `just-python`, we don't have to specify any tarball:
```
$ nix-build -A just-python
# docker load -i result
# docker run -t -i just-python
Python 2.7.10 (default, Jan 01 1970, 00:00:01) 
[GCC 4.9.3] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> 
```
We basically have a partial `docker build` working. Other stuff like handling multiple images ecc. are not working of course.
