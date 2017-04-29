From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumblebee: Build failure due to patch hashes
Date: Sat, 29 Apr 2017 05:48:28 +0000
Message-ID: <25314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25314
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`bumblebee` fails to build on NixOS unstable due to mismatched hashes for `modprobePatch` and `libkmodPatch`.

I'm unsure why the hashes have changed --- perhaps github patch output has changed in a way that `fetchpatch` isn't immune to?

### Steps to reproduce
`nix-build '<nixpkgs>' -A bumblebee`

## Technical details

* System: NixOS: `17.09pre104936.b0d07aa894 (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `17.09pre105622.f0fac3b578`

Build Output:
````
[ahmedtd@basis:~/tmp/bumblebee]$ nix-build '<nixpkgs>' -A bumblebee
these derivations will be built:
  /nix/store/bg4z0z2nrr0bj1v5p1pcvqaicmzabnwj-deceb14cdf2c90ff64ebd1010a674305464587da.patch.drv
  /nix/store/i356bcrly545k7m528m49kjlz72nl72k-1ada79fe5916961fc4e4917f8c63bb184908d986.patch.drv
  /nix/store/yd4w8y603yghy6bzx9hkwjywgnx7apga-nvidia-x11-375.39-4.9.22.drv
  /nix/store/55a0906rb61wl8y7zfwm3s1g8bvf98h8-bumblebee-3.2.1.drv
these paths will be fetched (12.21 MiB download, 72.33 MiB unpacked):
  /nix/store/29sr1vd94f6n8va6qk9f34j0p96xrni9-linux-4.9.22-dev
building path(s) ‘/nix/store/ss2ryfgmlriv96k4ag9i88bzspwfhanb-1ada79fe5916961fc4e4917f8c63bb184908d986.patch’
building path(s) ‘/nix/store/0rnayiv1da99iw3iysmfgh0rdl0mjv0d-deceb14cdf2c90ff64ebd1010a674305464587da.patch’
fetching path ‘/nix/store/29sr1vd94f6n8va6qk9f34j0p96xrni9-linux-4.9.22-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1vnx5nqkyvfp2361jkrh9mmkl7z936wq45sd3d7cr09yzkqz2rvi.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/29sr1vd94f6n8va6qk9f34j0p96xrni9-linux-4.9.22-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
trying https://github.com/Bumblebee-Project/Bumblebee/commit/deceb14cdf2c90ff64ebd1010a674305464587da.patch

trying https://github.com/Bumblebee-Project/Bumblebee/commit/1ada79fe5916961fc4e4917f8c63bb184908d986.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   931    0   931    0     0   2256      0 --:--:-- --:--:-- --:--:--  2368
100 23522    0 23522    0     0  54042      0 --:--:-- --:--:-- --:--:-- 54702
output path ‘/nix/store/ss2ryfgmlriv96k4ag9i88bzspwfhanb-1ada79fe5916961fc4e4917f8c63bb184908d986.patch’ has sha256 hash ‘11k98njp8scx528389ycqsv6mh9y01hg4bldmlkwdczsh527gnqi’ when ‘02vq3vba6nx7gglpjdfchws9vjhs1x02a543yvqrxqpvvdfim2x2’ was expected
killing process 30156
cannot build derivation ‘/nix/store/55a0906rb61wl8y7zfwm3s1g8bvf98h8-bumblebee-3.2.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/55a0906rb61wl8y7zfwm3s1g8bvf98h8-bumblebee-3.2.1.drv’ failed
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25314
