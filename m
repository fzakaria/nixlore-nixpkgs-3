From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pandoc-crossref can't be built, since it requires pandoc < 2.5, and nixpkgs pandoc is 2.5
Date: Tue, 15 Jan 2019 18:19:35 +0000
Message-ID: <53998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53998
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My system, which has the packages `pandoc` and `haskellPackages.pandoc-crossref`, can't be built, since that haskell package requires pandoc < 2.5.

### Steps to reproduce

Try to install both of the above packages. You'll probably see something like:
```
Setup: Encountered missing dependencies:
pandoc >=2.3 && <2.5

builder for '/nix/store/n004a4m7rha51j8m9mxmb99c5adkls10-pandoc-crossref-0.3.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/l48312cddcywhyqaipqx245s2i4y03ly-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x1pzb1c0miivd2158dyg84nfsyvzzrkf-nixos-system-jon-laptop-19.03pre166308.626233eee6e.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x1pzb1c0miivd2158dyg84nfsyvzzrkf-nixos-system-jon-laptop-19.03pre166308.626233eee6e.drv' failed
```
## Technical details
```
jon@jon-laptop ~> nix-shell -p nix-info --run "nix-info -m"
these derivations will be built:
  /nix/store/05j0g42m7rpqrivsa8i44radzkmippd0-bison-3.2.4.tar.gz.drv
  /nix/store/1ay4fkch5p8jz5w7fb91kl1q2h3dmwbw-readline70-005.drv
  /nix/store/4k03wm79zdyzvqwyh5awxl57iqvj7mx7-bash44-017.drv
  /nix/store/5p3v4ny38phq6d9w0nzy75q0l6rpb80x-bash44-015.drv
  /nix/store/6nahdwl1m8jakzl6n2rgyhmwpjp2md72-bash-4.4.tar.gz.drv
  /nix/store/6nk0cb9f6axdh88bqj86h04z2pysgh6d-bash44-007.drv
  /nix/store/92a10rivxqap034rkz8v0wxqvnvawgyr-bash44-012.drv
  /nix/store/97pdyawxhiw449n0i59q2hbrddb010pm-bash44-001.drv
  /nix/store/99bjlyd512clr7pnvjpja3jqwqslah7b-bash44-005.drv
  /nix/store/a07fn3q68zr5k5s5qa5sxc097607w9mz-bash44-018.drv
  /nix/store/cd4qjpgphlb9iynd4z8k3y0gqbak6b1l-bison-3.2.4.drv
  /nix/store/cv8rshrphlfxsv4qk8kz2zl7byvf5b5v-bash44-011.drv
  /nix/store/dlgp6i7mmh3lxbk9xchw7iiz6y286cf5-bash44-019.drv
  /nix/store/dzqll544p9kryk4xicpl5zvbf0ga9nb1-bash44-021.drv
  /nix/store/g62dif21r2j9mi5x8wj4dyljbw28d06y-bash44-010.drv
  /nix/store/hdlb1z30xd09v9xdwrh8llma0b50qnxh-bash44-004.drv
  /nix/store/i28i2x305377rldycp6pzfm3rgm3z2k2-bash44-022.drv
  /nix/store/j50wy9w5rzi0phymmb8n69a463y85gls-bash44-003.drv
  /nix/store/lnjsgy4hrdm09qsxacijnv7b6vp0gdsb-bash44-009.drv
  /nix/store/70w0pb25l0fblfamifkbnim94jm7b82q-readline70-001.drv
  /nix/store/awp7c58f1hg9xl5l2kmpa9b9hzhz455k-readline70-004.drv
  /nix/store/bbkpiff3h2p5llxlp0ayim3a4kvibiqi-readline70-002.drv
  /nix/store/m4aabk5f1bzkb1zjkv1akx8hqk02z2y2-ncurses-6.1-20181027.tgz.drv
  /nix/store/byh498na36fa9vjmmmp1phv0x3iqfxr9-ncurses-6.1-20181027.drv
  /nix/store/iaw5ah3zdxz7b4kqk4knrgdsy9lpbgn4-readline70-003.drv
  /nix/store/swlpmvfczsisjj0zi8g3jwhnaw7lh342-readline-7.0.tar.gz.drv
  /nix/store/mknq9r8pja2ldgdq0mcfg15kjr9rl7nz-readline-7.0p5.drv
  /nix/store/pk49j5ic0mp22ybz8q5ml8v27063vxnm-bash44-016.drv
  /nix/store/qv87bx5n7mbqrrpxav3c2qh0kflsz6ww-bash44-006.drv
  /nix/store/rxz6a4iqsdndi7cngjjld8wq2naz2k9w-bash44-008.drv
  /nix/store/s2xxpz22cqnazgzv71nv2rbk2sz37vq4-bash44-014.drv
  /nix/store/szrj16s5ykjn973g2kj95iznggw2m8li-bash44-013.drv
  /nix/store/xn4mrjyyaagfazf6c8x39capayr6pg59-bash44-020.drv
  /nix/store/yfdwfcym52msy8w9r56p9amxabf4fxpp-bash44-002.drv
  /nix/store/zjwnr8qzqdiwfvdhi2v11s3gvpq064s7-bash44-023.drv
  /nix/store/4jgzbwbac6nar8xkrs2cy6fagfvziyc9-bash-interactive-4.4-p23.drv
building '/nix/store/6nahdwl1m8jakzl6n2rgyhmwpjp2md72-bash-4.4.tar.gz.drv'...
building '/nix/store/97pdyawxhiw449n0i59q2hbrddb010pm-bash44-001.drv'...
building '/nix/store/yfdwfcym52msy8w9r56p9amxabf4fxpp-bash44-002.drv'...
building '/nix/store/j50wy9w5rzi0phymmb8n69a463y85gls-bash44-003.drv'...
building '/nix/store/hdlb1z30xd09v9xdwrh8llma0b50qnxh-bash44-004.drv'...
building '/nix/store/99bjlyd512clr7pnvjpja3jqwqslah7b-bash44-005.drv'...
building '/nix/store/qv87bx5n7mbqrrpxav3c2qh0kflsz6ww-bash44-006.drv'...
building '/nix/store/6nk0cb9f6axdh88bqj86h04z2pysgh6d-bash44-007.drv'...

trying http://tarballs.nixos.org/sha256/0a8515kyk4zsgmvlqvlganjfr7pq0j6kzpr4d6xx02kpbdr4n7i2

trying http://tarballs.nixos.org/sha256/03vzy7qwjdd5qvl3ydg99naazas2qmyd0yhnrflgjbbm64axja1y
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1bzdsnqaf05gdbqpsixhan8vygjxpcxlz1dd8d9f5jdznw3wq76y

trying http://tarballs.nixos.org/sha256/0lrwq6vyqism3yqv9s7kzaf3dsl4q5w9r5svcqz279qp7qca083h
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1cy8abf96hkrjhw921ndr0shlcnc52bg45rn6xri4v5clhq0l25d

trying http://tarballs.nixos.org/sha256/1f24wgqngmj2mrj9yibwvc2zvlmn5xi53mnw777g3l40c4m2x3ka
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1chqww2rj6g42b8s60q5zlzy0jzp684jkpsbrbfy1vzxja8mmpsi
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1jyz6snd63xjn6skk7za6psgidsd53k05cr3lksqybi0q6936syq
100  1439  100  1439    0     0   9224      0 --:--:-- --:--:-- --:--:--  9224
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
building '/nix/store/rxz6a4iqsdndi7cngjjld8wq2naz2k9w-bash44-008.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1946  100  1946    0     0  12316      0 --:--:-- --:--:-- --:--:-- 12316
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  4640  100  4640    0     0  29743      0 --:--:-- --:--:-- --:--:-- 29743
building '/nix/store/lnjsgy4hrdm09qsxacijnv7b6vp0gdsb-bash44-009.drv'...
100  1896  100  1896    0     0   7867      0 --:--:-- --:--:-- --:--:--  7867
100  1805  100  1805    0     0  11570      0 --:--:-- --:--:-- --:--:-- 11570
building '/nix/store/g62dif21r2j9mi5x8wj4dyljbw28d06y-bash44-010.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
building '/nix/store/cv8rshrphlfxsv4qk8kz2zl7byvf5b5v-bash44-011.drv'...
building '/nix/store/92a10rivxqap034rkz8v0wxqvnvawgyr-bash44-012.drv'...
100  1593  100  1593    0     0   8211      0 --:--:-- --:--:-- --:--:--  8211
100  2350  100  2350    0     0  10085      0 --:--:-- --:--:-- --:--:-- 75806
building '/nix/store/szrj16s5ykjn973g2kj95iznggw2m8li-bash44-013.drv'...
building '/nix/store/s2xxpz22cqnazgzv71nv2rbk2sz37vq4-bash44-014.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-014
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-013
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/0g1l56kvw61rpw7dqa9fcl9llkl693h73g631hrhxlm030ddssqb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/038p7mhnq9m65g505hi3827jkf9f35nd1cy00w8mwafpyxp44mnx
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/01lfhrkdsdkdz8ypzapr614ras23x7ckjnr60aa5bzkaqprccrc4
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1firw915mjm03hbbw9a70ch3cpgrgnvqjpllgdnn6csr8q04f546
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/0gh6lbb1rwpk44pvbamm6vzdfi50xnwkqd9v7s8cjwk3pz973hps
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 9157k  100 9157k    0     0  6768k      0  0:00:01  0:00:01 --:--:-- 8791k
building '/nix/store/5p3v4ny38phq6d9w0nzy75q0l6rpb80x-bash44-015.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1603  100  1603    0     0   7156      0 --:--:-- --:--:-- --:--:--  7156
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  5768  100  5768    0     0  38198      0 --:--:-- --:--:-- --:--:-- 38198
100  1670  100  1670    0     0   7625      0 --:--:-- --:--:-- --:--:--  7625
100  3117  100  3117    0     0  10459      0 --:--:-- --:--:-- --:--:-- 10459
building '/nix/store/pk49j5ic0mp22ybz8q5ml8v27063vxnm-bash44-016.drv'...
building '/nix/store/4k03wm79zdyzvqwyh5awxl57iqvj7mx7-bash44-017.drv'...
building '/nix/store/a07fn3q68zr5k5s5qa5sxc097607w9mz-bash44-018.drv'...
building '/nix/store/dlgp6i7mmh3lxbk9xchw7iiz6y286cf5-bash44-019.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  2223  100  2223    0     0   7057      0 --:--:-- --:--:-- --:--:--  7057
building '/nix/store/xn4mrjyyaagfazf6c8x39capayr6pg59-bash44-020.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  2834  100  2834    0     0   3227      0 --:--:-- --:--:-- --:--:--  3227

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-015
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-016
building '/nix/store/dzqll544p9kryk4xicpl5zvbf0ga9nb1-bash44-021.drv'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-018
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-019
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1255  100  1255    0     0   1279      0 --:--:-- --:--:-- --:--:--  1279
building '/nix/store/i28i2x305377rldycp6pzfm3rgm3z2k2-bash44-022.drv'...

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-020
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-017
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  2069  100  2069    0     0   5224      0 --:--:-- --:--:-- --:--:--  5224
building '/nix/store/zjwnr8qzqdiwfvdhi2v11s3gvpq064s7-bash44-023.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-021
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-022
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1671  100  1671    0     0   2983      0 --:--:-- --:--:-- --:--:--  2983
building '/nix/store/05j0g42m7rpqrivsa8i44radzkmippd0-bison-3.2.4.tar.gz.drv'...
100  1319  100  1319    0     0   2107      0 --:--:-- --:--:-- --:--:--  2107
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
building '/nix/store/m4aabk5f1bzkb1zjkv1akx8hqk02z2y2-ncurses-6.1-20181027.tgz.drv'...
100  5156  100  5156    0     0   9061      0 --:--:-- --:--:-- --:--:--  9061
building '/nix/store/swlpmvfczsisjj0zi8g3jwhnaw7lh342-readline-7.0.tar.gz.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1810  100  1810    0     0   5993      0 --:--:-- --:--:-- --:--:--  5993
building '/nix/store/70w0pb25l0fblfamifkbnim94jm7b82q-readline70-001.drv'...
100  1233  100  1233    0     0   1473      0 --:--:-- --:--:-- --:--:--  1473
building '/nix/store/bbkpiff3h2p5llxlp0ayim3a4kvibiqi-readline70-002.drv'...

trying https://ftpmirror.gnu.org/bash/bash-4.4-patches/bash44-023
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1143  100  1143    0     0   1388      0 --:--:-- --:--:-- --:--:--  1388
building '/nix/store/iaw5ah3zdxz7b4kqk4knrgdsy9lpbgn4-readline70-003.drv'...

trying https://invisible-mirror.net/archives/ncurses/current/ncurses-6.1-20181027.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1818  100  1818    0     0   3423      0 --:--:-- --:--:-- --:--:--  3423
building '/nix/store/awp7c58f1hg9xl5l2kmpa9b9hzhz455k-readline70-004.drv'...

trying https://ftpmirror.gnu.org/bison/bison-3.2.4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1557  100  1557    0     0   4012      0 --:--:-- --:--:-- --:--:-- 10449
building '/nix/store/1ay4fkch5p8jz5w7fb91kl1q2h3dmwbw-readline70-005.drv'...

trying http://tarballs.nixos.org/sha256/0d13sg9ksf982rrrmv5mb6a2p4ys9rvg9r71d6il0vr8hmql63bm
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

trying http://tarballs.nixos.org/sha256/0xm3sxvwmss7ddyfb11n6pgcqd1aglnpy15g143vzcf75snb7hcs
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/0n1dxmqsbjgrfxb1hgk5c6lsraw4ncbnzxlsx7m35nym6lncjiw7
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying ftp://ftp.invisible-island.net/ncurses/current/ncurses-6.1-20181027.tgz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

trying https://ftpmirror.gnu.org/readline/readline-7.0-patches/readline70-004
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://tarballs.nixos.org/sha256/1027kmymniizcy0zbdlrczxfx3clxcdln5yq05q9yzlc6y9slhwy
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 3653k  100 3653k    0     0  4744k      0 --:--:-- --:--:-- --:--:-- 4744k
100  2953  100  2953    0     0   6819      0 --:--:-- --:--:-- --:--:--  6819
100  1777  100  1777    0     0   3821      0 --:--:-- --:--:-- --:--:--  3821

trying https://ftpmirror.gnu.org/readline/readline-7.0-patches/readline70-005
building '/nix/store/cd4qjpgphlb9iynd4z8k3y0gqbak6b1l-bison-3.2.4.drv'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  1294  100  1294    0     0   3103      0 --:--:-- --:--:-- --:--:--  338k
100  1501  100  1501    0     0   2557      0 --:--:-- --:--:-- --:--:-- 10876
unpacking sources
unpacking source archive /nix/store/425dyn8ns97jrxq5ny2rmpw9lyp70qij-bison-3.2.4.tar.gz
100  1641  100  1641    0     0   3536      0 --:--:-- --:--:-- --:--:--  3536
source root is bison-3.2.4
setting SOURCE_DATE_EPOCH to timestamp 1545671770 of file bison-3.2.4/examples/rpcalc/rpcalc.y
patching sources
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/4r11z8hsgp1769fxcb8zl2csvjf010sr-bison-3.2.4
checking for a BSD-compatible install... /nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/lvhndwdy2q09fhwgzykjjigz7yxq5yiv-coreutils-8.30/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether make supports nested variables... (cached) yes
checking whether make supports the include directive... yes (GNU style)
checking for gcc... gcc
  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (78) RETR response: 550
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
100 2841k  100 2841k    0     0  2059k      0  0:00:01  0:00:01 --:--:-- 3921k
error: cannot download ncurses-6.1-20181027.tgz from any mirror
builder for '/nix/store/m4aabk5f1bzkb1zjkv1akx8hqk02z2y2-ncurses-6.1-20181027.tgz.drv' failed with exit code 1
cannot build derivation '/nix/store/byh498na36fa9vjmmmp1phv0x3iqfxr9-ncurses-6.1-20181027.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mknq9r8pja2ldgdq0mcfg15kjr9rl7nz-readline-7.0p5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4jgzbwbac6nar8xkrs2cy6fagfvziyc9-bash-interactive-4.4-p23.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4jgzbwbac6nar8xkrs2cy6fagfvziyc9-bash-interactive-4.4-p23.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53998
