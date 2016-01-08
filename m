From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv bloat
Date: Fri, 08 Jan 2016 00:38:01 +0000
Message-ID: <9655.c169851503@nixpkgs.nixlore.dev>
In-Reply-To: <9655@nixpkgs.nixlore.dev>
References: <9655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9655#issuecomment-169851503
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 506b491edd4937df63a2594a5d14b86d9e870710:

```
$ du -sck $(nix-store -qR $(nix-build -A stdenv)) | sort -nr
718680  total
347684  /nix/store/9k0dfmgp3wlnzil6m4dgbg1n948drb3b-llvm-3.7.0
236016  /nix/store/8gwqwvn2k1nfvnw3xz4n5ymg5gdmgpg5-clang-3.7.0
37520   /nix/store/b4rrhhs533ir7z5f82m8haa8qdr8v36f-icu4c-56.1
15328   /nix/store/p427bw6awm4rv8x3dph4za6gynp3062d-ncurses-5.9
10776   /nix/store/9fzrf9wripj4fybwn09c3xzvkwh25qc1-gettext-0.19.6
10596   /nix/store/jiwdg4gvlvkigk3dkzpxyxhnr2i2y7y5-coreutils-8.24
9920    /nix/store/vcv4hb3isw7rp7grc725skjjpblpsgd8-binutils-2.23.1
8352    /nix/store/kn1i9a6si3kskj25vsmv0ihh9rfgrdi4-Libsystem-1197.1.1
8008    /nix/store/7fi5j0hhb60arwrjk3cvl3ai6g7kydza-cctools-port-862
5632    /nix/store/ambhwjp4yr6bfg6k52iiv8hkmrd5fycm-adv_cmds-119-locale
5088    /nix/store/nnhl5b4mzgsmincz05jns5ngx2mjsdai-bash-4.3-p42
4828    /nix/store/b5h38zwyq2f9h2xcik30inyklb5sj5pl-libc++-3.7.0
2964    /nix/store/v5jqgmb409cwq6621bm9pp29nza9av00-gnutar-1.28
2724    /nix/store/bzf0w3v8b2x3dbbp0rmhjzd0anvg8l55-gawk-4.1.3
2528    /nix/store/50zlccqm128p16gqj9ax6zyds1pnsv52-CF-855.17
2316    /nix/store/x967xnkzw09zfwf05b5q1cxg0mx8f65w-gmp-5.1.3
1276    /nix/store/c5dimkrkr90qlqw9bzms34w6cr91cj2f-findutils-4.4.2
1116    /nix/store/fywq42mjmivkh4g1i1lq5kc30dyl8kjn-libiconv-41
848 /nix/store/74svaq49chabsbvvwvzajqr7ijdh6rd3-libc++abi-3.7.0
824 /nix/store/5wr970jr8p3wqi3ydzy3yvr07a11qjsn-gnumake-4.1
784 /nix/store/kwmil65qvqbbayyba332wsc76wbb0r7c-pcre-8.37
676 /nix/store/2dsczipb5amaknzbf05w7j0h01fs7zyr-xz-5.2.2
592 /nix/store/144cib3svkqpqavhc36l9fl1jjbbg78d-diffutils-3.3
400 /nix/store/bj98wr6m1cqnk20m01m282zaaxf1nm3q-gnugrep-2.22
328 /nix/store/gmzglzhdgbjx80nizcxxyy5r8hp072d3-zlib-1.2.8
288 /nix/store/q8zs47h8f4jxnqvs2814cvshsiz4z1fn-gzip-1.6
280 /nix/store/yicwy6dl04qpzrg71i8dyg3swk11jv8x-gnused-4.2.2
280 /nix/store/j5mz4ka98ifb3qh43rppnfh0s00cx8fl-bzip2-1.0.6
212 /nix/store/2zd9ygyh9wiwp31kj4m5f5rziskshf3h-patch-2.7.5
132 /nix/store/65mz1g0w9iydcvdz9lwfhdpmz3kb5778-ed-1.12
120 /nix/store/kn310xd85lv0dagk811a9mrx066zb36l-libffi-3.2.1
100 /nix/store/cxq16hncmgf4pmdc21hcdil4fxwdxa4c-cctools-binutils-darwin
92  /nix/store/rgpxhfsd8xivvqqhxgqi3kqwm1sciwpm-clang-wrapper-3.7.0
28  /nix/store/n2c5jzbpzlylw86whyfdsp430qp5c6ql-stdenv-darwin
4   /nix/store/zr8kv6m6565y3l7dc8rcc2cvwfmlv92v-compress-man-pages.sh
4   /nix/store/z82dl6ialp166drqihzkz67nkl6w3l16-move-sbin.sh
4   /nix/store/a92kz10cwkpa91k5239inl3fd61zp5dh-move-lib64.sh
4   /nix/store/7ps94j28m8jgrb4za09gckl37my915v1-patch-shebangs.sh
4   /nix/store/5hzb6zwq8xls6ny9pzg8h8rmp0p903y1-strip.sh
4   /nix/store/17h0mw5sipbvg70hdsn8i5mai4619l8c-move-docs.sh
```

So the pure `stdenv` gets rid of the CLTools, but the llvm issue is still there. I'll see what I can do about it.
