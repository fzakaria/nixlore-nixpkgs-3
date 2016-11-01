From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mercurial: drop support for hgk GUI extension
Date: Tue, 01 Nov 2016 16:03:01 +0000
Message-ID: <20059.c257607362@nixpkgs.nixlore.dev>
In-Reply-To: <20059@nixpkgs.nixlore.dev>
References: <20059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20059#issuecomment-257607362
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What benefit does removing `hgk` have? It won't make the closure size smaller because `tkinter` isn't passed in to `mercurial` so by default `hgk` won't work.

```
$ nix-store -qR $(nix-build -A mercurial)
/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24
/nix/store/22lsciby58xfsajvn3pxmlpx5pcivi00-attr-2.4.47
/nix/store/8k8m1hg9h0pw63pwdgsnnka834wwayq8-openssl-1.0.2j
/nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46
/nix/store/hfwd34bvdj9hx5lkhb51xim4nx5brbba-ncurses-6.0
/nix/store/lhknfbmwvarsh645fjk89hm2vnh5cffa-bzip2-1.0.6.0.1
/nix/store/njcbaxnl8wjmhdhs7x0654l6na7ayiqf-readline-6.3p08
/nix/store/amy9x080xy87qhk0812h46r6p14d1n7h-acl-2.2.52
/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25
/nix/store/pfqrxj5fdmhwsmifap9wg4zx3pcsazal-gdbm-1.12
/nix/store/qcnfkfm56yhbsnhhql5bl77rck5cqyln-zlib-1.2.8
/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib
/nix/store/wg0jh7dvlhi082jxq8vwz923nngcga28-db-5.3.28
/nix/store/xfcgxq9rmlrwygjfbci73l0x6v9xl3q0-sqlite-3.15.0
/nix/store/3zmw9vgvi8nflysjh5rzly5pdw4sfbv8-python-2.7.12
/nix/store/fz3kvnkakjnl7k8hxy329amx53w991s9-python2.7-setuptools-26.1.1
/nix/store/a0r334g2p1h1c1dy9zm651rxxq956p31-python2.7-dulwich-0.12.0
/nix/store/p7g546pywwp351k2s5hys9d8xwk4gmr5-python2.7-hg-git-0.8.5
/nix/store/dgxy7d8f7cx6c7c78fmgs8vkx9rnbxx5-mercurial-3.9.1
```
