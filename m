From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: Optional dependency on llvm?
Date: Thu, 14 Feb 2013 13:17:32 +0000
Message-ID: <312.c13546935@nixpkgs.nixlore.dev>
In-Reply-To: <312@nixpkgs.nixlore.dev>
References: <312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312#issuecomment-13546935
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fortunately, the ability to use LLVM can be compiled into GHC without actually having LLVM available. This means that the compiler can utilize LLVM if it is available, but the GHC binaries don't refer to LLVM directly, which is why GHC can be installed without installing LLVM as well. This state of affairs seems quite okay -- I don't don't see any benefit to be had from compiling GHC with LLVM support disabled entirely. It would make the binaries a litle bit smaller, but the size of the GHC closure wouldn't be affected.

Now, the ability to make GHC "know" about LLVM by default is useful, though, because people may want to use GHC+LLVM without having to worry about being LLVM available in $PATH. That's something the wrapper scripts could do. I'll take a look at this issue, but it's probably going to take some time. If someone feels strongly about this issue, please don't hesitate to beat me to it. :-)
