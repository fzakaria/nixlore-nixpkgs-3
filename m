From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] pythonPackages.fipy: init at 3.3
Date: Sun, 14 Jul 2019 17:38:43 +0000
Message-ID: <64643.c511221601@nixpkgs.nixlore.dev>
In-Reply-To: <64643@nixpkgs.nixlore.dev>
References: <64643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64643#issuecomment-511221601
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Jul 12, 2019 at 5:21 PM Christopher Ostrouchov
<notifications@github.com> wrote:
>
> @wd15 what other packages are necessary.
>
> https://github.com/ktchu/LSMLIB and the python module?

No, LSMLIB is not necessary.

> gmsh? I packaged pygmsh but it looks like it is a different package?

Yes, Gmsh is already part of Nix and FiPy does not require PyGmsh. I
need to see if I can get FiPy working with the version of Gmsh
currently in Nixpkgs. I'll look into this over the next few days.

> mpi4py?

Not currently necessary.

> tkinter?

Yes as Matplotlib doesn't seem to work correctly without this.

Remember that my Python 3 version of a working Nix recipe for FiPy can
be found here, https://github.com/usnistgov/fipy/blob/a34f2f7dc90f54204906ddf0177a3256b7280da3/default.nix

--
Daniel Wheeler
