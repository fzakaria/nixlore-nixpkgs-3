From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drop LD_LIBRARY_PATH for opengl programs
Date: Thu, 03 Dec 2015 18:37:58 +0000
Message-ID: <11434.c161742115@nixpkgs.nixlore.dev>
In-Reply-To: <11434@nixpkgs.nixlore.dev>
References: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-161742115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain about all the consequences. It isn't just `libGL*` &ndash; there can also be other required things on that path, e.g. `libvdpau_*` and `libcuda.so*`. But I guess the packages that stop finding libs should be fixable easily by adding the reference explicitly somehow.

What might also be a problem: during chrooted builds we have no `/run/opengl-driver*`, so if mesa is _removed_ from rpath, I think many executables wouldn't even start due to that dependency, e.g. through libcairo. That would be worked around if we only added `/run/opengl-driver*` at the beginning of rpath without removing the mesa reference.
