From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dsymutil for darwin
Date: Sun, 12 Aug 2018 15:05:48 +0000
Message-ID: <17753.c412348992@nixpkgs.nixlore.dev>
In-Reply-To: <17753@nixpkgs.nixlore.dev>
References: <17753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17753#issuecomment-412348992
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And by neutered, I don't mean deliberately, but more that Apple hadn't merged back their changes to LLVM in over a year, which was the period when they replaced their fully homegrown `dsymutil` with the LLVM version (and thus filled out all the missing features in it). Judging by https://github.com/llvm-mirror/llvm/commits/master/tools/dsymutil it looks like a fair amount has happened since then, but in that case we should probably stop putting a dummy `dsymutil` into `cctools` and actually just symlink to the LLVM one.
