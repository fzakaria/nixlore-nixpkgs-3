From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "meta" packages for util-linux, procps, and nettools
Date: Tue, 03 Apr 2018 19:10:51 +0000
Message-ID: <25188.c378363331@nixpkgs.nixlore.dev>
In-Reply-To: <25188@nixpkgs.nixlore.dev>
References: <25188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25188#issuecomment-378363331
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully all Linux can use "glibc.bin" ? Here is how I would implement it with unix-tools:

```
  getconf = singleBinary "getconf" {
    linux = pkgs.glibc.bin;
    darwin = pkgs.darwin.system_cmds;
  };
  iconv = singleBinary "iconv" {
    linux = pkgs.glibc.bin;
  };
  locale = singleBinary "locale" {
    linux = pkgs.glibc.bin;
  };
```

Basically they should be tied to the kernel, not the ABI/libc.
