From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple lib output directories for llvm package
Date: Sat, 30 Dec 2017 00:01:35 +0000
Message-ID: <33127.c354514563@nixpkgs.nixlore.dev>
In-Reply-To: <33127@nixpkgs.nixlore.dev>
References: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127#issuecomment-354514563
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if I install llvm with nix-env -i llvm I get the following two new store paths. I don't see anything missing. It's just that static and dynamic libs are separated.

FWIW we ensure the proper path is reported depending on whether folks want shared or static (default is whatever LLVM was built as):

```
will@dtznix:~$ nix-shell -p llvm_5 --run "llvm-config --libdir"
/nix/store/y8drwmz2h147a2dpb12ym0hqxvsv1nms-llvm-5.0.0-lib/lib
will@dtznix:~$ nix-shell -p llvm_5 --run "llvm-config --libdir --link-static"
/nix/store/4ipg4jy2fiw1fiqrdxdm6vv59jlr1qj4-llvm-5.0.0/lib
will@dtznix:~$ nix-shell -p llvm_5 --run "llvm-config --libdir --link-shared"
/nix/store/y8drwmz2h147a2dpb12ym0hqxvsv1nms-llvm-5.0.0-lib/lib
```
