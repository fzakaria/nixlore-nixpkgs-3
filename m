From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use bundled LLVM with Julia
Date: Fri, 04 Sep 2015 19:51:50 +0000
Message-ID: <9648.c137837826@nixpkgs.nixlore.dev>
In-Reply-To: <9648@nixpkgs.nixlore.dev>
References: <9648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9648#issuecomment-137837826
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar That actually won't work. We need to set the architecture manually, or the Julia build system will auto-detect. All the Hydra nodes are x86_64, so if we don't override, our "i686" builds will actually be x86_64. The reason the build fails is probably that we also need to override the architecture detection on LLVM. You could look at the LLVM expression to see what options we need, and look at the Julia Makefile to see how to pass options to the LLVM build.
