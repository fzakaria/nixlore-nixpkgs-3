From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64: llvm 7 fails to build on `staging-next`
Date: Wed, 08 May 2019 02:54:37 +0000
Message-ID: <56245.c490327448@nixpkgs.nixlore.dev>
In-Reply-To: <56245@nixpkgs.nixlore.dev>
References: <56245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56245#issuecomment-490327448
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test failure may happen because perf events are disabled in userspace, see https://github.com/llvm-mirror/llvm/blob/6b547686c5410b7528212e898fe30fc7ee7a70a3/tools/llvm-exegesis/lib/PerfHelper.cpp#L100-L102
