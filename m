From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Wed, 22 Aug 2018 23:42:48 +0000
Message-ID: <39986.c415223261@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-415223261
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I think the llvm6 expressions might have diverged a bit.

After some poking I found that llvm_6 (or clang_6, one of them) has a reference to libxml2 on Linux as well, where the llvm/clang 5 variant does not.  Investigating, there are some options set on 6 that don't really make sense while bootstrapping anyway...
