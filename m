From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: Optional dependency on llvm?
Date: Tue, 12 Feb 2013 15:13:42 +0000
Message-ID: <312.c13436748@nixpkgs.nixlore.dev>
In-Reply-To: <312@nixpkgs.nixlore.dev>
References: <312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312#issuecomment-13436748
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is true. The nice thing about finding llvm in $PATH is that packages which require LLVM can use the same GHC as the rest of them; adding LLVM to build inputs is enough switch enable that feature without re-building GHC. It is impure, though. Maybe a nice compromise would be to make LLVM an optional dependency of the GHC wrapper script? That would allow us to use one GHC closure for LLVM-enabled and -disabled compilation, but it would still be reasonably pure. @kosmikus, what do you think?
