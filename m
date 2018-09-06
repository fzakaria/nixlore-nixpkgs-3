From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv bloat
Date: Thu, 06 Sep 2018 00:34:35 +0000
Message-ID: <9655.c418924857@nixpkgs.nixlore.dev>
In-Reply-To: <9655@nixpkgs.nixlore.dev>
References: <9655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9655#issuecomment-418924857
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spoke to the LLVM folks a bit and it turns out it's trickier than expected for LLVM and clang. They don't really support dynamically linking against libclang from the clang binary, for example, and say that even dynamic linkage against libLLVM can slow things down nontrivially. They did however say that our binaries are unusually big (beanz said his toolchain was about half the size of ours, even with static linakge). I'm wondering if this is somewhere the lack of LTO is biting us. Not sure what else would cause such a discrepancy.
