From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libibverbs: added mlx4 and mthca userspace driver plugins
Date: Wed, 23 Mar 2016 08:24:35 +0000
Message-ID: <13968.c200241254@nixpkgs.nixlore.dev>
In-Reply-To: <13968@nixpkgs.nixlore.dev>
References: <13968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13968#issuecomment-200241254
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran some tests manually to check the packages in dependency.
For the moment, if I remove the *.accelio packages and samba4Full, everything else builds ok:

nix-build -k -A python27Packages.mpi4py -A bareos -A corosync -A gromacsMpi -A libceph -A scotch -A neuron-mpi -A librdmacm -A ceph -A python27Packages.h5py-mpi -A libibverbs -A gromacsDoubleMpi -A openmpi -A hdf5-mpi

samba4Full fails with:
Checking configure summary                                                                      : not found 
configure summary failed
