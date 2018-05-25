From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Date: Fri, 25 May 2018 16:53:16 +0000
Message-ID: <11970.c392117891@nixpkgs.nixlore.dev>
In-Reply-To: <11970@nixpkgs.nixlore.dev>
References: <11970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11970#issuecomment-392117891
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIF, on NixOS 18.03, one has to configure the `pulseaudioFull` package since the default `pulseaudioLight` does not ship with `module-x11-publish.so`.

It's debatable whether that module should be included in `pulseaudioLight`.

#### Working NixOS configuration
```nix
hardware.pulseaudio = {
    enable = true;

    # pulseaudioLight does *not* have module-x11-publish.so
    package = pkgs.pulseaudioFull;
}
```

#### System Info

`nix-info -m`
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.41, NixOS, 18.03.132405.ee80654b526 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(user): `"nixpkgs-18.03.132448.33682d9af4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
