From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] MPI support for HDF5 and SGE support for OpenMPI
Date: Tue, 02 Sep 2014 12:11:19 +0000
Message-ID: <3316.c54142375@nixpkgs.nixlore.dev>
In-Reply-To: <3316@nixpkgs.nixlore.dev>
References: <3316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3316#issuecomment-54142375
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric Thanks for that hint. I'm using Nix in single user mode on an openSUSE host, hence I can't use chroot builds there. So, I used nixops to construct a virtualbox machine for this purpose.

On that machine I can reproduce the issue with `nix-build`. However, I cannot reproduce it when I build in a nix-shell. Not even in a pure one. So, it must be some issue with the chroot environment.

The offending tests are spawning tests. I.e. a process that spawns its own mpi workers, rather than being run with the final number of processes from the beginning. Maybe this fails due to a restriction in the chroot environment?

Spawning mpi workers in a chroot environment seems like a quite uncommon usage scenario, so I will simply deactivate the offending test-cases. Do you agree with this?
