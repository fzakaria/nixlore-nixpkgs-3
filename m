From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 03 Oct 2018 02:55:40 +0000
Message-ID: <47182.c426495923@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-426495923
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tossed in Darwin support as well, using your commands.  I can confirm this still works on Linux, but I don't have access to a Darwin machine to test; would you mind giving it a try to make sure I didn't miss something in the conditionals?

I also swapped this to use `rpmextract` (which is a tiny script that does the command I was piping to cpio) and added both licenses for the redistributable (even though it's currently a no-op).  

Regarding `openmp`, we could omit it entirely, which would simplify the expression and reduce the dependencies.  Not everything that needs `mkl` needs a section that needs `openmp`, so we could have libraries/applications themselves add to `LD_LIBRARY_PATH` with `wrapProgram`.  Is that preferable?  That said, since the need of `openmp` is actually in `mkl` itself, it seems sensible to export it and have it "just work" without the caller having to know that.
