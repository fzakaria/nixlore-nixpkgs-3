From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity-tools.buildImage: permission denied
Date: Thu, 16 Jun 2022 14:12:44 +0000
Message-ID: <78743.c1157709096@nixpkgs.nixlore.dev>
In-Reply-To: <78743@nixpkgs.nixlore.dev>
References: <78743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78743#issuecomment-1157709096
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Permission Denied" issue occurs today on `master`:

```nix
with (builtins.getFlake github:NixOS/nixpkgs/master).legacyPackages.${builtins.currentSystem};

singularity-tools.buildImage {
  name = "simg-with-bash";
  contents = [ bash ];
  runScript = "echo $@";
}
```

Log:

```
these 5 derivations will be built:
  /nix/store/58w9p4zjgi1n6cjdzc7dva8kamldpsh9-singularity-layer-simg-with-bash.drv
...
cp: cannot create regular file '/nix/store/0bvzfrv3qqiw71kf09v8jsx76v6aaqid-singularity-layer-simg-with-bash/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/bash': Permission denied
cp: cannot remove '/nix/store/0bvzfrv3qqiw71kf09v8jsx76v6aaqid-singularity-layer-simg-with-bash/zwjm0gln1vk7x1akpyz0yxjsd1yc46gi-bash-5.1-p16/bin/sh': Permission denied
...
```
