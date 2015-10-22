From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is too big
Date: Thu, 22 Oct 2015 16:48:52 +0000
Message-ID: <8390.c150286402@nixpkgs.nixlore.dev>
In-Reply-To: <8390@nixpkgs.nixlore.dev>
References: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-150286402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the current numbers on 15.09 &ndash; ghc has ~1001 MB, consisting of:
- 133 MB of HTML docs which can be split easily and immediately,
- 100 MB of `*.so` libs (only!),
- 628 MB of `*.a` libs,
- 133 MB of `*hi` (`*.{hi,p_hi,dyn_hi}`) where I'm not certain about their role.
- _It's funny that the source tarball takes 52 MB unpacked..._

Apart from docs, `*.so` seem worth splitting, assuming that we do have stuff dynamically linked against them not needing the other parts. I can't see a separate option for the paths of `*.so` (in `./.configure --help`), so it's likely we will have to move them manually and then somehow make ghc find those files. Maybe putting `-L/foo/bar` somewhere would be enough. _Any ideas about this stuff?_ (I don't much use Haskell libs myself.)
