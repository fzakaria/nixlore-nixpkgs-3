From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Tue, 06 Dec 2016 13:29:57 +0000
Message-ID: <20941.c265149704@nixpkgs.nixlore.dev>
In-Reply-To: <20941@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#issuecomment-265149704
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I can't figure out how to appropriately patch the CMakeLists.txt, I don't think I can get around building polly twice: once in llvm.nix, and again in clang.nix.

I think this might be an example of the perfect use-case of multiple build outputs. Polly has to be in the llvm/tools/polly dir upon building clang in order to statically link it, unless the cmake file is patched.
