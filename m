From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Tue, 25 Oct 2016 11:44:30 +0000
Message-ID: <19834.c256012360@nixpkgs.nixlore.dev>
In-Reply-To: <19834@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#issuecomment-256012360
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't this be done with a `clangStdenv` without adding any special logic to boost? Keep in mind that the darwin builds already use LLVM and libc++ (and boost builds fine), so I'm a little confused as to why you need to be creating a special boost expression with an exact version of libcxx and clang.

My sense is that if you used `clangStdenv`, you'd automatically get the `-nostdinc` and `libcxx` in scope, as well as `toolset = "clang"` and so on.
