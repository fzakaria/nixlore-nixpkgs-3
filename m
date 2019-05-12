From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sun, 12 May 2019 15:39:06 +0000
Message-ID: <24844.c491606035@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491606035
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @edolstra about the problems with symlink trees. Every package would need such a symlink tree, programs and libraries. Even if it would improve performance, I think we should be looking for less hacky solutions.

I understand that the following were attempted separately without conclusive results:
- Changing `DT_NEEDED` to absolute paths using `patchelf`.
- Changing sonames to absolute paths, resulting in anything linking to that library in automatically having the absolute path in `DT_NEEDED`.

What I dislike about both of the above is that virtually nobody does it that way in the existing Linux ecosystem. I suspect that even if we make a good effort to make it work, we will keep having problems, because software just doesn't expect this (in many cases it will come down to the different-versions problem). Note that these solutions also prevent overriding libraries (which is a hack but sometimes necessary).

I think we should try to restrict the search path for each `DT_NEEDED` entry individually. The problem with `RUNPATH` is that it affects *all* `DT_NEEDED` entries, resulting in quadratic time. We could extend the dynamic linker to allow a `DT_NEEDED` entry to itself specify search paths, for example by putting the search path after the library name like this: `DT_NEEDED=libfoo.so.1:/dir1/lib:/dir2/lib`.

The current automatic `RUNPATH` stripping in `fixupPhase` (`patchelf --shrink-rpath`) could be replaced with migrating `RUNPATH` directories to `DT_NEEDED` entries that need it. This would always remove `RUNPATH` so binaries generally wouldn't have `RUNPATH`, except when needed to find libraries loaded using `dlopen`.
