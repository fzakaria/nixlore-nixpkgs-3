From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_9: fix compilation of HIP-code
Date: Tue, 14 Jan 2020 18:15:42 +0000
Message-ID: <77476.c574304659@nixpkgs.nixlore.dev>
In-Reply-To: <77476@nixpkgs.nixlore.dev>
References: <77476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77476#issuecomment-574304659
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however means clang also depends on the llvm binutils

Clang already has a runtime dependency on llvm, so this is no problem (or at the worst just a few extra wrappers).

Ideally we could upstream this to LLVM. I think instead of using `C.getDriver().Dir` here, it would be better to do a find_program in CMake like is done for https://github.com/llvm-mirror/clang/blob/65acf43270ea2894dffa0d0b292b92402f80c8cb/CMakeLists.txt#L91-L92. Perhaps just a ticket for LLVM would do.
