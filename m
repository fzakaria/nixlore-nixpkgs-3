From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-bootstrap-tools-cross.nix build failure
Date: Thu, 14 May 2015 13:57:10 +0000
Message-ID: <7834.c102044546@nixpkgs.nixlore.dev>
In-Reply-To: <7834@nixpkgs.nixlore.dev>
References: <7834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7834#issuecomment-102044546
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the source for that "exit code 77". In /tmp/nix-build-gnugrep-2.21-armv7l-unknown-linux-gnueabi.drv-3/grep-2.21/config.log:

```
configure:4477: checking whether the C compiler works
configure:4499: armv7l-unknown-linux-gnueabi-gcc    conftest.c  >&5
/nix/store/i0l0jjkk82wsqz9z5yhg35iy78bjq684-glibc-2.21/lib/libgcc_s.so: file not recognized: File format not recognized
collect2: error: ld returned 1 exit status
configure:4503: $? = 1
configure:4541: result: no
[...error: C compiler cannot create executables...]
```

After that, configure dumps a bunch of variables and exits with status 77.
