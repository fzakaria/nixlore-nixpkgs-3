From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Wed, 10 Jul 2019 23:05:26 +0000
Message-ID: <64565.r260397645@nixpkgs.nixlore.dev>
In-Reply-To: <64565@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#pullrequestreview-260397645
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just a little more cleanup, doesn't change the closure though :)

```
$ nix-store -q --tree ./result # after
/nix/store/wzdw64avynfad1mlr11sb7qa02v86jdz-kjv
+---/nix/store/7bkv33x88dc64yhjvfvjvh0fqyhlliwj-bash-4.4-p23
    +---/nix/store/bjmg1g133m9xwxa0iy5inp2snvnfg151-glibc-2.27
    |   +---/nix/store/bjmg1g133m9xwxa0iy5inp2snvnfg151-glibc-2.27 [...]
    +---/nix/store/7bkv33x88dc64yhjvfvjvh0fqyhlliwj-bash-4.4-p23 [...]
```
```
$ nix-store -q --tree ./result # before
/nix/store/av5h5mj4w1cxc0kxm31ndawn4pcrc18g-kjv
+---/nix/store/7bkv33x88dc64yhjvfvjvh0fqyhlliwj-bash-4.4-p23
    +---/nix/store/bjmg1g133m9xwxa0iy5inp2snvnfg151-glibc-2.27
    |   +---/nix/store/bjmg1g133m9xwxa0iy5inp2snvnfg151-glibc-2.27 [...]
    +---/nix/store/7bkv33x88dc64yhjvfvjvh0fqyhlliwj-bash-4.4-p23 [...]
```
