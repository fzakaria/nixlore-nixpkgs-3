From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkg: nixos-rebuild writing to file: No space left on device
Date: Fri, 08 Jan 2016 16:17:57 +0000
Message-ID: <12241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12241
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
root@hackbook> nixos-rebuild switch --upgrade
...
...
...
*** Downloading ‘https://cache.nixos.org/nar/1hq0kvnq8s2zd36iajwgsbv3nqpbf1hp9gkf1zfiqcwhhc19cvh1.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/m5p9prpxrifvsxmvlb9fcg7rkp87qfzd-libidn-1.32’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  127k  100  127k    0     0  59913      0  0:00:02  0:00:02 --:--:-- 59944
error: preallocating file of 18368 bytes: No space left on device
download of ‘https://cache.nixos.org/nar/1w70lgyr82n4crb1jx7dc0hh21spyaiah25sg0b49qzayvppxk0m.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/409fhzpjgsccjkz8ib5sjb18f3vaqkix-libgpg-error-1.20’ from any binary cache
fetching path ‘/nix/store/409fhzpjgsccjkz8ib5sjb18f3vaqkix-libgpg-error-1.20’ failed with exit code 1
fetching path ‘/nix/store/qvy0xvh5aajzxxpxin6dmrlxj40sz5b6-libjpeg-turbo-1.4.2’...
killing process 9534
fetching path ‘/nix/store/0l4izgcda96alwzmw9pwanwl8isndlx6-libmad-0.15.1b’...
killing process 9542
killing process 9541
killing process 7623
killing process 9214
killing process 9389
killing process 7882
killing process 9189
killing process 9224
killing process 8997
error: some substitutes for the outputs of derivation ‘/nix/store/4j30bggzmjydl5lksjl4ljig0gijslla-mesa-noglu-11.0.5.drv’ failed (usually happens due to networking issues); try ‘--fallback’ to build derivation from source 
[1] root@hackbook> nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-16.03pre73316.93d8671//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
unpacking channels...
terminate called after throwing an instance of 'nix::SysError'
  what():  writing to file: No space left on device
cannot unpack the channels at /run/current-system/sw/bin/nix-channel line 169.
[255] root@hackbook>
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12241
