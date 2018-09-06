From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Thu, 06 Sep 2018 15:35:38 +0000
Message-ID: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am on this commit ca2ba44cab47767c8127d1c8633e2b581644eb8f

and for some reason 
```
  /nix/store/mykr9jcwszlm4dm11b04iqzma0mm5k7k-kernel-modules-shrunk.drv
  /nix/store/cyplzyfcfj6kbwbyxj6i865k1fasihl9-stage-1-init.sh.drv
  /nix/store/bvidg730pc3dpi75a9g8v8qgh4amf4vq-initrd.drv
  /nix/store/0lqk4xkq6ymklpfz7n2m04h9w8271js1-nixos-system-jedha-19.03.git.ca2ba44cab4.drv
building '/nix/store/2vaywry475m0m3d43pq1ky6zh7z3ryn0-system-path.drv'...
building '/nix/store/sxrkq6bcm4rb17vlwjl064scsbgz9a6h-user-environment.drv'...
building '/nix/store/s78mba4n6x37s9sssfs7nx8qybh79n82-xserver.conf.drv'...
building '/nix/store/zxj2nmjzkwi2kv8jchfy6pxmkdnf0yqn-xsession.drv'...
created 42 symlinks in user environment
Directory '/nix/store/dxmg6lfqacxl5kxq52p7887xfwpnw5c3-user-environment/share/mime/packages' does not exist!
note: keeping build directory '/tmp/nix-build-user-environment.drv-3'
builder for '/nix/store/sxrkq6bcm4rb17vlwjl064scsbgz9a6h-user-environment.drv' failed with exit code 1
note: keeping build directory '/tmp/nix-build-xserver.conf.drv-3'
note: keeping build directory '/tmp/nix-build-xsession.drv-3'
cannot build derivation '/nix/store/10s3b5mr4g0mp6kr7bkxf8f67qqi33rq-etc.drv': 1 dependencies couldn't be built

```
I tried reverting df05618f2a075c2c727bdcb6d44741d5d5c2ef16 to no avail (as it seemed losely related).
I also removed my overlay with a similar effect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46162
