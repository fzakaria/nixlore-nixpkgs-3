From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: fix the build
Date: Wed, 13 Jun 2018 00:57:51 +0000
Message-ID: <41907.c396780089@nixpkgs.nixlore.dev>
In-Reply-To: <41907@nixpkgs.nixlore.dev>
References: <41907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41907#issuecomment-396780089
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I can do that, however currently .so's referring to these libraries resolve well:

```
~/P/n/nixpkgs (powershell-fix|…) $ ldd /nix/store/wb1nbgl7kav2wdsy6hbb20ngznwpbzma-powershell-6.0.2/share/powershell/*.so | grep lttng
	liblttng-ust.so.0 => /nix/store/08ziz6wz4gznjmn5j3n7g9jk5ydk7r3j-lttng-ust-2.10.1/lib/liblttng-ust.so.0 (0x00007fef06584000)
	liblttng-ust-tracepoint.so.0 => /nix/store/08ziz6wz4gznjmn5j3n7g9jk5ydk7r3j-lttng-ust-2.10.1/lib/liblttng-ust-tracepoint.so.0 (0x00007fef054c7000)
~/P/n/nixpkgs (powershell-fix|…) $ ldd /nix/store/wb1nbgl7kav2wdsy6hbb20ngznwpbzma-powershell-6.0.2/share/powershell/*.so | grep pam
	libpam.so.0 => /nix/store/bx17bcz9z9gh7bjh22vi3qk3s8206izw-linux-pam-1.3.0/lib/libpam.so.0 (0x00007fed8c8a6000)
	libpam.so.0 => /nix/store/bx17bcz9z9gh7bjh22vi3qk3s8206izw-linux-pam-1.3.0/lib/libpam.so.0 (0x00007f10ec332000)
```
Do you think I need to cover that in `makeLibraryPath` anyway?
