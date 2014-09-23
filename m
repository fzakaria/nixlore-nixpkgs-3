From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fail if patch in "patches" does not exist
Date: Tue, 23 Sep 2014 06:16:12 +0000
Message-ID: <4175.c56480002@nixpkgs.nixlore.dev>
In-Reply-To: <4175@nixpkgs.nixlore.dev>
References: <4175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4175#issuecomment-56480002
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inlining for future reference, without patch

```
installing `cmplayer-0.8.16'
these derivations will be built:
  /nix/store/5bv3qqh8v74v2r4mk1b69l4zm84bsy78-cmplayer-0.8.16.drv
building path(s) `/nix/store/c57rgglcs0p6ifjf675bkr2i7qs9cfab-cmplayer-0.8.16'
building /nix/store/c57rgglcs0p6ifjf675bkr2i7qs9cfab-cmplayer-0.8.16
unpacking sources
unpacking source archive /nix/store/m7nsl0319zrysrvgjf9qcklpddi7aabr-cmplayer-0.8.16-source.tar.gz
source root is cmplayer-0.8.16
patching sources
applying patch ./fix-gcc48.patch
/nix/store/jargmklxc925yl6ry56ql16fjg71mr51-stdenv/setup: line 576: ./fix-gcc48.patch: No such file or directory
configuring
patching script interpreter paths
./configure: interpreter directive changed from "/bin/bash" to "/nix/store/mkgzispcfvqi8z65wjngkw8zdf0v15n4-bash-4.2-p47/bin/bash  "
configure flags: --prefix=/nix/store/c57rgglcs0p6ifjf675bkr2i7qs9cfab-cmplayer-0.8.16 --qmake=qmake
Checking for ffmpeg ... yes
Checking for libmpg123 ... yes
Checking for libass ... yes
Checking for dvdread ... yes
Checking for dvdnav ... yes
Checking for libbluray ... yes
Checking for icu-uc ... yes
Checking for chardet ... yes
Checking for glib ... yes
Checking for vaapi ... yes
Checking for vdpau ... yes
...
```

with patch

```
installing `cmplayer-0.8.16'
these derivations will be built:
  /nix/store/5bv3qqh8v74v2r4mk1b69l4zm84bsy78-cmplayer-0.8.16.drv
building path(s) `/nix/store/c57rgglcs0p6ifjf675bkr2i7qs9cfab-cmplayer-0.8.16'
building /nix/store/c57rgglcs0p6ifjf675bkr2i7qs9cfab-cmplayer-0.8.16
unpacking sources
unpacking source archive /nix/store/m7nsl0319zrysrvgjf9qcklpddi7aabr-cmplayer-0.8.16-source.tar.gz
source root is cmplayer-0.8.16
patching sources
applying patch ./fix-gcc48.patch
file ./fix-gcc48.patch does not exist or not readable
builder for `/nix/store/5bv3qqh8v74v2r4mk1b69l4zm84bsy78-cmplayer-0.8.16.drv' failed with exit code 1
error: build of `/nix/store/5bv3qqh8v74v2r4mk1b69l4zm84bsy78-cmplayer-0.8.16.drv' failed
```

Reminds me that I started looking why Hydra fails to build cmplayer.
