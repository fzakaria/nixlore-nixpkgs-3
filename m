From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy304: dead link (again)
Date: Fri, 12 Apr 2019 13:57:46 +0000
Message-ID: <59354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59354
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Debian archive containing the patches for the nvidiaLegacy304 package doesn't exist anymore.

```
trying http://httpredir.debian.org/debian/pool/non-free/n/nvidia-graphics-drivers-legacy-304xx/nvidia
-graphics-drivers-legacy-304xx_304.137-5.debian.tar.xz                                              
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current                     
                                 Dload  Upload   Total   Spent    Left  Speed                       
100   407  100   407    0     0   8659      0 --:--:-- --:--:-- --:--:--  8847                      
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0                      
curl: (22) The requested URL returned error: 404 Not Found
```

https://github.com/NixOS/nixpkgs/blob/928d51a9cbb3fee296da23fe297737147eb9bb05/pkgs/os-specific/linux/nvidia-x11/default.nix#L65-L66

The closest matching files are either `nvidia-graphics-drivers-legacy-304xx_304.137-5~bpo9+1.debian.tar.xz` or `nvidia-graphics-drivers-legacy-304xx_304.137-5~deb9u1.debian.tar.xz`.

I'm unable to compute the hashes for those file as the `nix-prefetch-url` command line tool returns an error:

```
nix-prefetch-url 'http://cdn-fastly.deb.debian.org/debian/pool/non-free/n/nvidia-graphics-drivers-legacy-304xx/nvidia-graphics-drivers-legacy-304xx_304.137-5~deb9u1.debian.tar.xz'
error: invalid character '~' in name 'nvidia-graphics-drivers-legacy-304xx_304.137-5~deb9u1.debian.tar.xz'
```

### Steps to reproduce

```
  services.xserver.videoDrivers = [ "nvidiaLegacy304" ];
  nixpkgs.config.allowBroken = true;
```

on NixOS 19.03.


## Technical details

NixOS 18.09 being upgraded to 19.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59354
