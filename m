From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nvidia] : 404 error while installing nvidia driver
Date: Fri, 12 May 2017 04:40:54 +0000
Message-ID: <25721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25721
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
- `nixos-rebuild build` try to access the following dead link while building `nvidia`
    https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel_4.10.patch?h=packages/nvidia

### Steps to reproduce
- add following line to `/etc/nixos/configuration.nix`

    services.xserver.videoDrivers = [ "nvidia" ];

## Technical details

* System: NixOS: `17.09pre107265.0afb6d789c (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `"17.09pre107265.0afb6d789c"`
* Sandboxing enabled: `build-use-sandbox = false`

## Error log (partial)

    building path(s) ‘/nix/store/r580h44jw2vlxf8yhbailq59pdqa09rd-nvidia’
    
    trying https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel_4.10.patch?h=packages/nvidia
      % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                     Dload  Upload   Total   Spent    Left  Speed
      0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
    curl: (22) The requested URL returned error: 404 
    error: cannot download nvidia from any mirror

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25721
