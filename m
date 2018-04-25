From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: reduce closure size
Date: Wed, 25 Apr 2018 10:30:19 +0000
Message-ID: <39254.rc184011330@nixpkgs.nixlore.dev>
In-Reply-To: <39254.patch.9e43ca5cb4e0@nixpkgs.nixlore.dev>
References: <39254@nixpkgs.nixlore.dev> <39254.patch.9e43ca5cb4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39254#discussion_r184011330
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -22,7 +22,7 @@ in pythonPackages.buildPythonApplication rec {
>        --replace 'self.init_system = ""' 'self.init_system = "systemd"'
>  
>      substituteInPlace cloudinit/config/cc_growpart.py \
> -      --replace 'util.subp(["growpart"' 'util.subp(["${cloud-utils}/bin/growpart"'
> +      --replace 'util.subp(["growpart"' 'util.subp(["${e2fsprogs}/bin/growpart"'

Does e2fsprogs actually contain growpart?
```
$ nix-build -A e2fsprogs .
/nix/store/q5vqv079srs8y131qgsqnh4422azc013-e2fsprogs-1.43.9-bin
$ find /nix/store/q5vqv079srs8y131qgsqnh4422azc013-e2fsprogs-1.43.9-bin/ -name growpart
$ # no results
```

(Nixpkgs version: 6c064e6b1f34a8416f990db0cc617a7195f71588 )
