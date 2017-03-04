From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.0.0-r23 -> 1.0.6
Date: Sat, 04 Mar 2017 18:04:42 +0000
Message-ID: <23460.c284169206@nixpkgs.nixlore.dev>
In-Reply-To: <23460@nixpkgs.nixlore.dev>
References: <23460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23460#issuecomment-284169206
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eep, looks like 'spgen' needs a patchelf or something--it refers to the /lib/ld-linux interpreter. 'spgen.opt' is fine though:

```console
$ file result/lib/coccinelle/spgen/spgen*
result/lib/coccinelle/spgen/spgen:     ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.24, BuildID[sha1]=a3bf1fc28c6611d0dce213eae47df8a02bfdf397, not stripped
result/lib/coccinelle/spgen/spgen.opt: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/68sa3m89shpfaqq1b9xp5p1360vqhwx6-glibc-2.25/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```
