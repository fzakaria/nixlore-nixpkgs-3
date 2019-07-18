From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 19:46:07 +0000
Message-ID: <65017.c512960207@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512960207
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the Nix derivation always copies the XA state tracker pkg-config, and it looks like mesa's meson.build only builds it when certain gallium drivers are included. I'm not sure if this is intentional, or an oversight on upstream's part when they added iris. I've asked in #dri-devel.

This seems to build, at least:
```
(pkgs.mesa.override {
   galliumDrivers = [ "r300" "r600" "radeonsi" "nouveau" "virgl" "svga" "swrast" "swrast" "virgl" "iris" ];
})  
```

However, after system activation, I see this:

```
[cole@xeep:/run/opengl-driver/lib/dri]$ ls /nix/store/w36z32hx86xxxbbdpbkanf42gi0sn9q9-mesa-19.1.1-drivers/lib/dri | rg iris
iris_dri.so

[cole@xeep:/run/opengl-driver/lib/dri]$ ls /run/opengl-driver/lib/dri | rg iris

```
