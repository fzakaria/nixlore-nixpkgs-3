From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Hdf5
Date: Sat, 11 Jun 2016 21:31:31 +0000
Message-ID: <14622.c225395616@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622#issuecomment-225395616
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the missing header issue is fixed in hdf5 1.10.0-patch1.

While upstream appears to allow you to choose between the autotools and cmake, I would highly recommend against using cmake here. The cmake option is first and foremost there to add support for the windows platform and on quite a few occasions I've walked away with the impression linux was far more thoroughly tested with the autotools-based system. Executables or headers would be missing from the installation with cmake on linux. I've reported the issues I noticed and they were addressed but I'm not sure there I didn't miss anything.

Why do I even care? Isn't the outcome all the same? That's how it is for LLVM e.g., right? Well, in this case, no, not at all. If you use cmake to build, your shared library will end up with such a name that you cannot link to it via -lhdf. You would instead have to use -lhdf5-static or -lhdf5-shared (which I think is highly non-standard). The list of headers that are installed is very different, the defines that make it into H5pubconf.h are very different (I can provide more details on this if you're interested). The list goes on.

LLVM was or still is providing both build systems with the eventual goal of switching entirely to cmake. This is not the case here.
