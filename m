From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-iconv does not build using a custom store location
Date: Thu, 10 Oct 2019 07:54:46 +0000
Message-ID: <70856.c540446400@nixpkgs.nixlore.dev>
In-Reply-To: <70856@nixpkgs.nixlore.dev>
References: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856#issuecomment-540446400
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there,

surely.

```
$ nix show-derivation /cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv
{
  "/cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv": {
    "outputs": {
      "out": {
        "path": "/cvmfs/packages.redbeardlab.com/nix/store/s4ngz2ldi99w6akynd2q8v9rw828xy61-glibc-iconv-2.27"
      }
    },
    "inputSrcs": [
      "/cvmfs/packages.redbeardlab.com/nix/store/hsh249gg9vw61kg2czbw53f66wshn95f-default-builder.sh"
    ],
    "inputDrvs": {
      "/cvmfs/packages.redbeardlab.com/nix/store/20njp15bqm4j9fyx6yl7rjs2haija33a-glibc-2.27.drv": [
        "dev"
      ],
      "/cvmfs/packages.redbeardlab.com/nix/store/7vb2ng9qqrakllzq3xlzh3x1pjx0pgrg-bootstrap-tools.drv": [
        "out"
      ],
      "/cvmfs/packages.redbeardlab.com/nix/store/i0bxhaym4vnykrgl89g2apl2d8wqnx19-bootstrap-stage4-stdenv-linux.drv": [
        "out"
      ]
    },
    "platform": "x86_64-linux",
    "builder": "/cvmfs/packages.redbeardlab.com/nix/store/h7qkq8vh4xnm0d3r23l08f10nqx2yylv-bootstrap-tools/bin/bash",
    "args": [
      "-e",
      "/cvmfs/packages.redbeardlab.com/nix/store/hsh249gg9vw61kg2czbw53f66wshn95f-default-builder.sh"
    ],
    "env": {
      "buildCommand": "mkdir -p $out/include\nln -sv /cvmfs/packages.redbeardlab.com/nix/store/b6qgg8bag7cn1yn4dnhn30svi1p3gzr3-glibc-2.27-dev/include/iconv.h $out/include\n",
      "buildInputs": "",
      "builder": "/cvmfs/packages.redbeardlab.com/nix/store/h7qkq8vh4xnm0d3r23l08f10nqx2yylv-bootstrap-tools/bin/bash",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "name": "glibc-iconv-2.27",
      "nativeBuildInputs": "",
      "out": "/cvmfs/packages.redbeardlab.com/nix/store/s4ngz2ldi99w6akynd2q8v9rw828xy61-glibc-iconv-2.27",
      "outputs": "out",
      "passAsFile": "buildCommand",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "stdenv": "/cvmfs/packages.redbeardlab.com/nix/store/0af07q9zna7mdyqk0nkyhpmv27dn7yf9-bootstrap-stage4-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux"
    }
  }
}
$ nix-store -r /cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv
these derivations will be built:
  /cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv
building '/cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv'...
unpacking sources
variable $src or $srcs should point to the source
builder for '/cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv' failed with exit code 1
error: build of '/cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv' failed

```

But I can't see anything wrong on it...
