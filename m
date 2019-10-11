From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Fri, 11 Oct 2019 17:20:45 +0000
Message-ID: <70939.c541151188@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541151188
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the following additional detail to the main ticket:
root user is unaffected for some reason, so the following works:
```
$ sudo HOME=/root NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt /nix/store/6chjfy4j6hjwj5f8zcbbdg02i21x1qsi-nix-2.3.1/bin/nix-channel --update nixpkgs
```
but e.g. the following executed as non root (but with Nix profile and otherwise OK):
```
$ NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt /nix/store/6chjfy4j6hjwj5f8zcbbdg02i21x1qsi-nix-2.3.1/bin/nix-env -i curl
warning: there are multiple derivations named 'curl-7.65.3'; using the first one
installing 'curl-7.65.3'
these paths will be fetched (49.90 MiB download, 192.95 MiB unpacked):
  /nix/store/03l6hvws0lfnacvmsvnrwq44xzr5f2gi-nghttp2-1.39.2-dev
  /nix/store/11ddf9h4gvxka1xsjcmzaiykr7lbbi89-libssh2-1.9.0-dev
  /nix/store/121pfq5xb2vv1k62hc9qasp9682hj13a-keyutils-1.6-lib
  /nix/store/1qf7hlv38gqzzspgcldxqjqyj29fvw2g-libkrb5-1.17-dev
  /nix/store/22h3f311fjymkvp683kb657jycs7i5pn-glibc-2.27-bin
  /nix/store/24l5rfm2xhqkx96jvq0rg8pplb89b9hv-gcc-8.3.0
  /nix/store/282634kzyw5irqaixs1zbrpbi0nwha14-libev-4.27
  /nix/store/3hdlcd12cc9c95ym9cic4237kgp5sh1n-libssh2-1.9.0
  /nix/store/4c4pi48ixfizi96arhh0dii91bg2ccb6-curl-7.65.3-bin
  /nix/store/53g2nqsz0p8gm6wvp8lvlpavrx44jmdg-curl-7.65.3
  /nix/store/5q5rc4jy6ahwlqy82237dmx5shf6l4q8-curl-7.65.3-dev
  /nix/store/95b8n40rwpw1wynfm1gl2p3s0gr4l4r9-openssl-1.1.1d-dev
  /nix/store/cvzxhlj94pfqi34gx9h0j9c91s0jxw50-nghttp2-1.39.2-lib
  /nix/store/d97kkhkxwj9lxjl4ba81jlzplyzlzjb8-gcc-8.3.0-lib
  /nix/store/f8zs7mknva4rdx7zxr6j54y0igh3pras-zlib-1.2.11
  /nix/store/fbgcs45cy46z8r8bf9vcv4czayxx01zr-nghttp2-1.39.2
  /nix/store/hnzhghlb1k8r1cibhircbba15q3c1j22-libkrb5-1.17
  /nix/store/ily14d68xl11cnbbkf9svwnzwsrrnzah-bash-4.4-p23
  /nix/store/jhnkyazfsqkmdpnbxa3him212bxg6v4x-nghttp2-1.39.2-bin
  /nix/store/kksyrix1bpklvgkmvngcv0q9nh8hn2fl-glibc-2.27
  /nix/store/lpdrw0mrfq8lmhqvinfrcryyh74x52r6-c-ares-1.15.0
  /nix/store/lrnpy7nv1rrigc4d62fiwr4wkryimzxr-linux-headers-4.19.16
  /nix/store/qwm593x9sxd48vz09s523qi4zywfhsks-glibc-2.27-dev
  /nix/store/rv0gdqsiyc9fx5byi77dfya1sh1wn961-openssl-1.1.1d
  /nix/store/y8azj9zp91v7mg3mldncxm90yjx3f81l-zlib-1.2.11-dev
  /nix/store/yfvzwavadc56lrjkb78gxln2k1ya4pj8-openssl-1.1.1d-bin
  /nix/store/zx8fiy6iqbjfy314ip0k49ja2i6fjqf0-curl-7.65.3-debug
copying path '/nix/store/kksyrix1bpklvgkmvngcv0q9nh8hn2fl-glibc-2.27' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/0c22kgkv46kswl7ndqybcr22gb1ykbhidcj591qkf1740la8f0x1.nar.xz': SSL peer certificate or SSH remote key was not OK (60); retrying in 311 ms
...
```
