From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Fri, 08 Jan 2016 18:12:21 +0000
Message-ID: <11865.c170077980@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-170077980
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swraid test is failing with out of memory exception, reverting https://github.com/NixOS/nixpkgs/commit/00aac09d24343b7beb8a07cbd5affdb110199c67 actually fixes it but then following error occurs:

```
machine: must succeed: nixos-rebuild switch >&2
machine# > > > > > > > > > > > > > > > > > > > building Nix...
machine# [    9.366267] dhcpcd[692]: eth0: probing for an IPv4LL address
machine# [    9.495965] systemd[1]: Started Nix Daemon.
machine# [    9.502463] nix-daemon[716]: accepted connection from pid 715, user root (trusted)
machine# [    9.619185] nix-daemon[716]: accepted connection from pid 719, user root (trusted)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/37lk94lzfgmf3x3si23bi7xwgrhyy177.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/6flnja8068w1lwnhjw88f9lsgf77lg89.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/fl641x87p42i4r0nf74brm6lwjvapa4g.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/aymhkd65g8fy03ar4c3yssp180dnh4pv.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/4l3nkwjv4z2lvkhxr1i94f4lqw5isswn.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/w3y63q62a4y99m9j51zx05acspw1wxkq.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/z4z6la8bkkhc227n68vrq7zqbfdmrw4b.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/k8i9i1vmlipaxajj95bgn2zjkdmz36v7.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/k0vqprjmxybr7clvfljk13zsdjwklcch.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/nyw8s7kqbwapr0hlx3xxw6j3zqa1dlsx.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ldj18wicxhjf0739kr08p0rbnsby7zr9.narinfo’ (Curl error 6)
machine# these derivations will be built:
machine#   /nix/store/4z0jdl9baq0sv7353n5xv738bxinx08x-bootstrap-tools.tar.xz.drv
machine#   /nix/store/8pvv9kjda7hs0mrrn9km3f5wmhp3fygs-mirrors-list.drv
machine#   /nix/store/6brhkj9bxyg56jhj62m2gvnjn5nm38dy-nix-1.10.tar.xz.drv
machine#   /nix/store/pi866p41dsp26rlpq5r79h2a35gx2vrn-busybox.drv
machine#   /nix/store/rlbfc41y1hkdhympy67lbfg8r6nc93ab-bootstrap-tools.drv
machine#   /nix/store/x40as51v8pj51s33l8hmziqrx8dcs8vc-stdenv-linux-boot.drv
machine#   /nix/store/zrlcc9g3vw579c3vskvgb387ad7x6gjy-mirrors-list.drv
machine#   /nix/store/l3ibd0rcvaqq0n8p5j780b0gw9zyykpc-pkg-config-0.29.tar.gz.drv
machine#   /nix/store/q1rl94kqphsx90hd765vwxc2vk8l0d48-pkg-config-0.29.drv
machine#   /nix/store/mq209nls1l67nrhv6qxqak7c60wxipz5-nix-1.10.drv
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/37lk94lzfgmf3x3si23bi7xwgrhyy177.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/6flnja8068w1lwnhjw88f9lsgf77lg89.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/aymhkd65g8fy03ar4c3yssp180dnh4pv.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/fl641x87p42i4r0nf74brm6lwjvapa4g.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/4l3nkwjv4z2lvkhxr1i94f4lqw5isswn.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/w3y63q62a4y99m9j51zx05acspw1wxkq.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/k0vqprjmxybr7clvfljk13zsdjwklcch.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/k8i9i1vmlipaxajj95bgn2zjkdmz36v7.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/z4z6la8bkkhc227n68vrq7zqbfdmrw4b.narinfo’ (Curl error 6)
machine# building path(s) ‘/nix/store/4l3nkwjv4z2lvkhxr1i94f4lqw5isswn-mirrors-list’
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/nyw8s7kqbwapr0hlx3xxw6j3zqa1dlsx.narinfo’ (Curl error 6)
machine# download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/ldj18wicxhjf0739kr08p0rbnsby7zr9.narinfo’ (Curl error 6)
machine# building path(s) ‘/nix/store/nyw8s7kqbwapr0hlx3xxw6j3zqa1dlsx-bootstrap-tools.tar.xz’
machine# downloading ‘http://tarballs.nixos.org/stdenv-linux/x86_64/8d66a51a872af1ab58edc68a2ebddcc79958b563/bootstrap-tools.tar.xz’...
machine# error: unable to download ‘http://tarballs.nixos.org/stdenv-linux/x86_64/8d66a51a872af1ab58edc68a2ebddcc79958b563/bootstrap-tools.tar.xz’: Couldn't resolve host name (6)
machine# builder for ‘/nix/store/4z0jdl9baq0sv7353n5xv738bxinx08x-bootstrap-tools.tar.xz.drv’ failed with exit code 1
machine# cannot build derivation ‘/nix/store/rlbfc41y1hkdhympy67lbfg8r6nc93ab-bootstrap-tools.drv’: 1 dependencies couldn't be built
machine# building path(s) ‘/nix/store/aymhkd65g8fy03ar4c3yssp180dnh4pv-nix-1.10.tar.xz’
machine# cannot build derivation ‘/nix/store/l3ibd0rcvaqq0n8p5j780b0gw9zyykpc-pkg-config-0.29.tar.gz.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/q1rl94kqphsx90hd765vwxc2vk8l0d48-pkg-config-0.29.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/mq209nls1l67nrhv6qxqak7c60wxipz5-nix-1.10.drv’: 1 dependencies couldn't be built
machine# error: build of ‘/nix/store/mq209nls1l67nrhv6qxqak7c60wxipz5-nix-1.10.drv’ failed
machine: exit status 1
machine: output: 
error: command `nixos-rebuild switch >&2' did not succeed (exit code 1)
```
