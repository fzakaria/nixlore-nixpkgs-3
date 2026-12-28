From: "Malc832" <Malc832@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Mon, 28 Dec 2026 17:59:50 +0000
Message-ID: <607338.c8159386551@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8159386551
X-GitHub-Login: Malc832
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > On which nixpkgs git commit was this failure observed?
>
> Hm, doesn't the issue template ask for a reproducer (with explicit nixpkgs revision)? Did you skip that? Why?

no idea , how to find the the specific commit , I am pulling it from unstable .
```
System metadata
Base : 26.11 , Package pulling from nix-unstable
unstablePkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz")  .... 
'''


I have tried to update it but it hits the same dependencie issue .

error: Cannot build '/nix/store/63wdp4dfk7rcnc4qdcc4p7r3f0qd3cs0-python3.14-opentelemetry-instrumentation-sqlalchemy-0.64b0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/a48awak1lfdj8cgs6iz26xg13vi6j14z-python3.14-opentelemetry-instrumentation-sqlalchemy-0.64b0
         /nix/store/zkqzmnv3k384hxflfkky6khhaxpbngzh-python3.14-opentelemetry-instrumentation-sqlalchemy-0.64b0-dist
error: Cannot build '/nix/store/ifs37fjhhq07vllv9hysbp8rczlac2k7-open-webui-0.14.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0azac00bxk351y8yd0281gmapn0cfj5f-open-webui-0.14.1
         /nix/store/nw59wjmj8imd34mj69lw54w2n45l9nai-open-webui-0.14.1-dist
error: Cannot build '/nix/store/23971i8xz9r5hxn0npihk40ld0cpyxng-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/24s233dxm7l4k35s83wkayawm4ndbd8s-system-path
error: Cannot build '/nix/store/8n1804vr26wr29kyxb6wa3ghwsiznx2a-nixos-system-Malc-nixos-26.11.3765.6aa7b2cef3e5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n4vmdapcbsb70fblhv5mz86sq28y8zk7-nixos-system-Malc-nixos-26.11.3765.6aa7b2cef3e5
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
malc@Malc-nixos:/etc/nixos/ >
