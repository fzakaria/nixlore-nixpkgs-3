From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: change default to 3.9
Date: Thu, 17 Nov 2016 12:47:59 +0000
Message-ID: <20461.c261238298@nixpkgs.nixlore.dev>
In-Reply-To: <20461@nixpkgs.nixlore.dev>
References: <20461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20461#issuecomment-261238298
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I assume you've built whatever depends on it on Linux? I vaguely remember `mesa` and things downstream from it using llvm.

The issues with LLVM have mostly been around certain changes in libc++ that happened in 3.8, and made several packages stop compiling with it. Those issues are obviously exacerbated by Darwin using LLVM to build _everything_, but I imagine you might find similar issues on whichever packages build with it on Linux too.
