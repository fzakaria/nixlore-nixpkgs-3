From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby depends on gcc at runtime (through groff)
Date: Mon, 31 Oct 2016 19:09:21 +0000
Message-ID: <20027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20027
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On current master (e675b2c0deb24aabbefbfe342945c20cab616bfb):

```shell
$ du -sclh $(nix-store -qR $(nix-build -A ruby)) | sort -h
52K	/nix/store/6sya68fdf8cpy7f551k5qixygrvp510n-libffi-3.2.1
120K	/nix/store/qcnfkfm56yhbsnhhql5bl77rck5cqyln-zlib-1.2.8
172K	/nix/store/22lsciby58xfsajvn3pxmlpx5pcivi00-attr-2.4.47
200K	/nix/store/amy9x080xy87qhk0812h46r6p14d1n7h-acl-2.2.52
216K	/nix/store/zcpldgg897w74p687banahkzq6n6gij5-libyaml-0.1.7
396K	/nix/store/0cxgkxcf5p0d4aqvvz1qph3b79az9sii-readline-6.3p08
500K	/nix/store/iiard66d2yyq2l00c8dy13vqxl538b1s-pcre-8.39
688K	/nix/store/hhfqb77x27ysib6bsjir16z3lq9g2fxs-gdbm-1.12
832K	/nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46
848K	/nix/store/yx3b0ngsrlzmxyqc8marsfbx3h32ahrp-gnused-4.2.2
1.3M	/nix/store/k1f60knhfgy8li0kmkn7vi9f5fdlwchi-gnugrep-2.25
3.4M	/nix/store/25f2psxis6myah3dym4b9hdx7z1r8d8x-openssl-1.0.2j
4.7M	/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib
7.5M	/nix/store/yf2i243g91mw1vml2lnfbsqsw2hpwx00-ncurses-6.0
8.6M	/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3
11M	/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25
23M	/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24
49M	/nix/store/b7l0hkcp6wd2c9w2yxgjj4jr9jlpsbzs-perl-5.22.2
92M	/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1
202M	total
```


```shell
$ nix-store -q --graph $(nix-build -A ruby)
digraph G {
"/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [label = "ruby-2.3.1", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/0cxgkxcf5p0d4aqvvz1qph3b79az9sii-readline-6.3p08" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "black"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "red"];
"/nix/store/25f2psxis6myah3dym4b9hdx7z1r8d8x-openssl-1.0.2j" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "green"];
"/nix/store/6sya68fdf8cpy7f551k5qixygrvp510n-libffi-3.2.1" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "blue"];
"/nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "magenta"];
"/nix/store/hhfqb77x27ysib6bsjir16z3lq9g2fxs-gdbm-1.12" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "burlywood"];
"/nix/store/k1f60knhfgy8li0kmkn7vi9f5fdlwchi-gnugrep-2.25" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "black"];
"/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "red"];
"/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "green"];
"/nix/store/qcnfkfm56yhbsnhhql5bl77rck5cqyln-zlib-1.2.8" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "blue"];
"/nix/store/yf2i243g91mw1vml2lnfbsqsw2hpwx00-ncurses-6.0" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "magenta"];
"/nix/store/zcpldgg897w74p687banahkzq6n6gij5-libyaml-0.1.7" -> "/nix/store/fsia61ydqhjdii5kblkj6bn420dx5s3d-ruby-2.3.1" [color = "burlywood"];
"/nix/store/0cxgkxcf5p0d4aqvvz1qph3b79az9sii-readline-6.3p08" [label = "readline-6.3p08", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/0cxgkxcf5p0d4aqvvz1qph3b79az9sii-readline-6.3p08" [color = "black"];
"/nix/store/yf2i243g91mw1vml2lnfbsqsw2hpwx00-ncurses-6.0" -> "/nix/store/0cxgkxcf5p0d4aqvvz1qph3b79az9sii-readline-6.3p08" [color = "red"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" [label = "glibc-2.24", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/25f2psxis6myah3dym4b9hdx7z1r8d8x-openssl-1.0.2j" [label = "openssl-1.0.2j", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/25f2psxis6myah3dym4b9hdx7z1r8d8x-openssl-1.0.2j" [color = "green"];
"/nix/store/6sya68fdf8cpy7f551k5qixygrvp510n-libffi-3.2.1" [label = "libffi-3.2.1", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/6sya68fdf8cpy7f551k5qixygrvp510n-libffi-3.2.1" [color = "blue"];
"/nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46" [label = "bash-4.3-p46", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46" [color = "magenta"];
"/nix/store/hhfqb77x27ysib6bsjir16z3lq9g2fxs-gdbm-1.12" [label = "gdbm-1.12", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/hhfqb77x27ysib6bsjir16z3lq9g2fxs-gdbm-1.12" [color = "burlywood"];
"/nix/store/k1f60knhfgy8li0kmkn7vi9f5fdlwchi-gnugrep-2.25" [label = "gnugrep-2.25", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/k1f60knhfgy8li0kmkn7vi9f5fdlwchi-gnugrep-2.25" [color = "black"];
"/nix/store/iiard66d2yyq2l00c8dy13vqxl538b1s-pcre-8.39" -> "/nix/store/k1f60knhfgy8li0kmkn7vi9f5fdlwchi-gnugrep-2.25" [color = "red"];
"/nix/store/iiard66d2yyq2l00c8dy13vqxl538b1s-pcre-8.39" [label = "pcre-8.39", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/iiard66d2yyq2l00c8dy13vqxl538b1s-pcre-8.39" [color = "green"];
"/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" [label = "groff-1.22.3", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" [color = "blue"];
"/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib" -> "/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" [color = "magenta"];
"/nix/store/b7l0hkcp6wd2c9w2yxgjj4jr9jlpsbzs-perl-5.22.2" -> "/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" [color = "burlywood"];
"/nix/store/cjsvvfvx39bs4qj097j253c8mb75cpw6-bash-4.3-p46" -> "/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" [color = "black"];
"/nix/store/yx3b0ngsrlzmxyqc8marsfbx3h32ahrp-gnused-4.2.2" -> "/nix/store/ns5k6agfrn3immv5nj04kdyk6f6qw5p4-groff-1.22.3" [color = "red"];
"/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib" [label = "gcc-5.4.0-lib", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/9nw5abnvdw91vrgv1z9x06560nxhyka8-gcc-5.4.0-lib" [color = "green"];
"/nix/store/b7l0hkcp6wd2c9w2yxgjj4jr9jlpsbzs-perl-5.22.2" [label = "perl-5.22.2", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/b7l0hkcp6wd2c9w2yxgjj4jr9jlpsbzs-perl-5.22.2" [color = "blue"];
"/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25" -> "/nix/store/b7l0hkcp6wd2c9w2yxgjj4jr9jlpsbzs-perl-5.22.2" [color = "magenta"];
"/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25" [label = "coreutils-8.25", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25" [color = "burlywood"];
"/nix/store/amy9x080xy87qhk0812h46r6p14d1n7h-acl-2.2.52" -> "/nix/store/nwq2mdczlhs3hcrdkbw131kkyaxyknn1-coreutils-8.25" [color = "black"];
"/nix/store/amy9x080xy87qhk0812h46r6p14d1n7h-acl-2.2.52" [label = "acl-2.2.52", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/amy9x080xy87qhk0812h46r6p14d1n7h-acl-2.2.52" [color = "red"];
"/nix/store/22lsciby58xfsajvn3pxmlpx5pcivi00-attr-2.4.47" -> "/nix/store/amy9x080xy87qhk0812h46r6p14d1n7h-acl-2.2.52" [color = "green"];
"/nix/store/22lsciby58xfsajvn3pxmlpx5pcivi00-attr-2.4.47" [label = "attr-2.4.47", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/22lsciby58xfsajvn3pxmlpx5pcivi00-attr-2.4.47" [color = "blue"];
"/nix/store/qcnfkfm56yhbsnhhql5bl77rck5cqyln-zlib-1.2.8" [label = "zlib-1.2.8", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/qcnfkfm56yhbsnhhql5bl77rck5cqyln-zlib-1.2.8" [color = "magenta"];
"/nix/store/yf2i243g91mw1vml2lnfbsqsw2hpwx00-ncurses-6.0" [label = "ncurses-6.0", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/yf2i243g91mw1vml2lnfbsqsw2hpwx00-ncurses-6.0" [color = "burlywood"];
"/nix/store/yx3b0ngsrlzmxyqc8marsfbx3h32ahrp-gnused-4.2.2" [label = "gnused-4.2.2", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/yx3b0ngsrlzmxyqc8marsfbx3h32ahrp-gnused-4.2.2" [color = "black"];
"/nix/store/zcpldgg897w74p687banahkzq6n6gij5-libyaml-0.1.7" [label = "libyaml-0.1.7", shape = box, style = filled, fillcolor = "#ff0000"];
"/nix/store/1jwkjzrivp541v5ibgzb4wc2avla5zx9-glibc-2.24" -> "/nix/store/zcpldgg897w74p687banahkzq6n6gij5-libyaml-0.1.7" [color = "red"];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20027
