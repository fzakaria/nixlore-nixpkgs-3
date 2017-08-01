From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Tue, 01 Aug 2017 07:27:33 +0000
Message-ID: <27657.c319290967@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-319290967
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the building of `which` on staging.
https://nix-cache.s3.amazonaws.com/log/5i4cra7k0gxdkj38ngwjrnv018yrvqx8-xz-5.2.3.drv

```
XZ Utils 5.2.3

System type:
checking whether we are cross compiling... configure: error: in `/build/which-2.21':
configure: error: cannot run C compiled programs.
If you meant to cross compile, use `--host'.
See `config.log' for more details
builder for ‘/nix/store/sjmpwmqfz580hnw7ymhf44bklbm5jxc6-which-2.21.drv’ failed with exit code 1
```
Or is it due to a bug in one of the earlier cross compiling commits?
