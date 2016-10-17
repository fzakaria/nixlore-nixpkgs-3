From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Clang link time optimization for darwin
Date: Mon, 17 Oct 2016 02:23:25 +0000
Message-ID: <19312.c254097997@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312#issuecomment-254097997
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Thanks for reviewing the changes. Much appreciated.

I had noticed that 3 complete builds of llvm/clang were done but didn't do a before/after comparison so didn't realize it was due to my changes.

The LLVM 3.7 changes at https://github.com/NixOS/nixpkgs/pull/19312/files#diff-cf6aa7f087ebdb6ee5061fdbfad9375aR31 and https://github.com/NixOS/nixpkgs/pull/19312/files#diff-cf6aa7f087ebdb6ee5061fdbfad9375aR41 that set the compatibility version are unfortunately required to make it all work because it's not possible to change the compatibility version that `ld` looks for using `install_name_tool`. And without the change `ld` will only load the `libLTO.dylib` files with a compatibility version of 3.7. This wouldn't be an issue if the stdenv was using clang 3.8 because llvm 3.8 correctly sets the compatibility version for `libLTO.dylib` to 1.

One way to avoid the llvm 3.7 changes would be if there was some way to change the compatibility version for `libLTO.dylib` directly in the `ld` binary generated (similar to how `install_name_tool` is used to rename the library that `ld` references from `libLTO.3.7.dylib` to `libLTO.dylib`). Is there some way to accomplish that?
