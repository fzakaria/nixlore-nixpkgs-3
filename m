From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Fri, 26 Aug 2016 22:21:56 +0000
Message-ID: <18015.c242866028@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242866028
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 

```
[deepfire@andromedae:~]$ cat /etc/nix/nix.conf
# WARNING: this file is generated from the nix.* options in
# your NixOS configuration, typically
# /etc/nixos/configuration.nix.  Do not edit it!
build-users-group = nixbld
build-max-jobs = 8
build-cores = 1
build-use-sandbox = true
build-sandbox-paths =  /bin/sh=/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42/bin/bash /nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42 /nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24
binary-caches =
trusted-binary-caches =
binary-cache-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
signed-binary-caches = *

trusted-users = root
allowed-users = *
```

Is `build-use-chroot` known broken?  Should I disable it?
