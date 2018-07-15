From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update nginx modules
Date: Sun, 15 Jul 2018 21:42:13 +0000
Message-ID: <43580.c405120564@nixpkgs.nixlore.dev>
In-Reply-To: <43580@nixpkgs.nixlore.dev>
References: <43580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43580#issuecomment-405120564
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @fpletz 
Builded with modules -  
```
    modules = [
      nginxModules.rtmp
      nginxModules.dav
      nginxModules.moreheaders
      nginxModules.ipscrub
      nginxModules.lua
      nginxModules.develkit
      nginxModules.set-misc
      nginxModules.pam
      nginxModules.sla
      nginxModules.fancyindex
      nginxModules.statsd
      nginxModules.upstream-check
    ];
```
nix-build -A nginxMainline -A nginxUnstable -A nginx -A ~/.nox/nixpkgs
```
make[1]: Leaving directory '/tmp/nix-build-nginx-1.15.1.drv-0/nginx-1.15.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1
patching script interpreter paths in /nix/store/zi1wilfd9a7nxl89d32vdlak7n2jdjx1-nginx-1.14.0
checking for references to /tmp/nix-build-nginx-1.14.0.drv-0 in /nix/store/zi1wilfd9a7nxl89d32vdlak7n2jdjx1-nginx-1.14.0...
shrinking /nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1/bin/nginx
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1/bin
patching script interpreter paths in /nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1
checking for references to /tmp/nix-build-nginx-1.15.1.drv-0 in /nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1...
/nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1
/nix/store/k3fh6038g3s890i99hp87i8jkrdybg5b-nginx-1.15.1
/nix/store/zi1wilfd9a7nxl89d32vdlak7n2jdjx1-nginx-1.14.0
/nix/store/xczawcvj0z4shg2scyhhsqj5lxpsmgz4-nginx-1.14.0

```
