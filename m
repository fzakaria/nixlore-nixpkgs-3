From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Thu, 14 Mar 2019 21:22:30 +0000
Message-ID: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't think I'd end up running into https://github.com/NixOS/nixpkgs/issues/55588, https://github.com/NixOS/nixpkgs/issues/53653 , ~~but the recently released ghidra wants a really old version of eclipse for its ghidraDev plugin~~ (edit: misunderstood an error). I figured I could try getting an old version of eclipse from an old version of nixpkgs, since (sadly imo) nixpkgs only really accepts one version of a package at a time.

Building off an old github release like the following yields the pasted errors:
```
nix-shell -I "nixpkgs=https://github.com/NixOS/nixpkgs/archive/d75d0cbb6a351fa6ccbdcfe4abe96c8c582ea968.tar.gz" -E "(import <nixpkgs> {}).eclipse" -v 2>&1 | xclip -i -selection clipboard
```
```
these derivations will be built:
[...snip...]
  /nix/store/vg4hyqa8jgwqpz966r728yxcfn76frkw-Eclipse.drv
building '/nix/store/zmw16913cabf8cvbdg2kxhax801ap5ic-bootstrap-tools.cpio.bz2.drv'...
curl 7.19.4 (i686-pc-linux-gnulibc1) libcurl/7.19.4
Protocols: tftp ftp telnet dict http file
Features: IPv6 Largefile
downloading /nix/store/nh1xjqkkccglnickb0hlkdznvbn61yjx-bootstrap-tools.cpio.bz2 from http://nixos.org/tarballs/stdenv-linux/x86_64/r16022/bootstrap-tools.cpio.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
143   286  143   286    0     0   3916      0 --:--:-- --:--:-- --:--:--  8411
curl: (1) Protocol https not supported or disabled in libcurl
builder for '/nix/store/zmw16913cabf8cvbdg2kxhax801ap5ic-bootstrap-tools.cpio.bz2.drv' failed with exit code 1
cannot build derivation '/nix/store/k3x2hhdqjpqavrjr89h12g8536fibyq5-bootstrap-tools.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k858rhkrp20d2x25kz3dq5z0b2zxsnzw-bash-4.1-p2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1ms1c0i34nlkv7hrr8frlmyk3ark9sb6-hook.drv', '/nix/store/25q38m484fcwbiaa2z3vx91zsf15s8gy-fontconfig-2.7.3.drv', '/nix/store/3266y6lpddav8pgynwng80mlfhh1v21h-zlib-1.2.3.drv', '/nix/store/3lbb3frzrl08p3gphy4dnpcqrjzz2wxw-gtk+-2.16.2.drv', '/nix/store/3z6wbfx6nncsxvf6z2jk6jbr587wlzb4-freetype-2.3.11.drv', '/nix/store/42vn11x75cli2lk02qwr3gnznnnzysrv-glibc-2.11.1.drv', '/nix/store/638lf3p857cjmkyj8jzn5l28lqv9389l-libXtst-1.1.0.drv', '/nix/store/7w995gf6nkid8vbwdfqxhjk1qk2rc22k-stdenv-linux.drv', '/nix/store/9xb2b10imbc7g75s555m0kj2l0wami95-jre-1.6.0_16.drv', '/nix/store/bpgnsjgp9aiwdr99ymw40g2gry3r6wc1-eclipse-SDK-3.5.2-linux-gtk-x86_64.tar.gz.drv', '/nix/store/c45hxigp6ajiyd0pj1l3s77mzbnbaxp0-libXrender-0.9.5.drv', '/nix/store/g0m5lwcr6sq7pmkraias6w7ws0f44vvm-bash-4.1-p2.drv', '/nix/store/k858rhkrp20d2x25kz3dq5z0b2zxsnzw-bash-4.1-p2.drv', '/nix/store/li1035n6b2k1ph26ajxq3dkvh9jp23id-libX11-1.3.2.drv', '/nix/store/rd6ibbivnh6hhhncl7w56n73asc9s5x6-patchelf-0.5.drv', '/nix/store/snsnysh14b3qy17dp9v3cqki8zrk3b34-glib-2.20.1.drv', '/nix/store/vg4hyqa8jgwqpz966r728yxcfn76frkw-Eclipse.drv' failed
```
By @LnL7 's advice, I used `nix-store --add-fixed sha256 <path>` (which is now documented with https://github.com/NixOS/nix/pull/2724) to add that archive, and other archives that were missing with later similar errors:
 ```
trying http://ftpmirror.gnu.org/findutils/findutils-4.4.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
error checking the existence of http://nixos.org/tarballs/sha256/24b9a850af45e1a277e234b9eb090b52305a2e1c6b02addeb3ae98b4b49d37ce:
curl: (1) Protocol https not supported or disabled in libcurl
```
There's an HTTPS redirect there which is the original problem, but if you try to resolve the tarballs url in the browser you also run into a 404.

edit: correction about ghidraDev wanting an old eclipse, I misunderstood an error

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57666
