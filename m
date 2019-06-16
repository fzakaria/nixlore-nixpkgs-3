From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.4 -> 0.0.7
Date: Sun, 16 Jun 2019 16:14:50 +0000
Message-ID: <63217.c502465517@nixpkgs.nixlore.dev>
In-Reply-To: <63217@nixpkgs.nixlore.dev>
References: <63217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63217#issuecomment-502465517
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit sure, sadly this one seems to be broken.

Looks like this is not pure, as it is trying to fetch out.

```
$ ./bin/bazelisk 
2019/06/16 18:10:52 Downloading https://releases.bazel.build/0.26.1/release/bazel-0.26.1-linux-x86_64...
```

When running unpure, after building it manually. It errors with :

```
$ /nix/store/agwgqv2jxrzb417jaqmy20pjicr2siif-bazelisk-0.0.7/bin/bazelisk
2019/06/16 18:13:22 could not run Bazel: could not start Bazel: fork/exec /home/mmahut/.cache/bazelisk/bin/bazel-0.26.1-linux-x86_64: no such file or directory
$ file /home/mmahut/.cache/bazelisk//bin/bazel-0.26.1-linux-x86_64 
/home/mmahut/.cache/bazelisk//bin/bazel-0.26.1-linux-x86_64: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.24, BuildID[sha1]=84c4e45ee5c0442e44ecb9540495bb374d87721e, not stripped
$  ldd /home/mmahut/.cache/bazelisk//bin/bazel-0.26.1-linux-x86_64 |grep "not found"
	libstdc++.so.6 => not found
$
```
