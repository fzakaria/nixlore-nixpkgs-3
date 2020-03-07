From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 4.0.2 -> 4.0.3
Date: Sat, 07 Mar 2020 14:34:41 +0000
Message-ID: <81948.c596094614@nixpkgs.nixlore.dev>
In-Reply-To: <81948@nixpkgs.nixlore.dev>
References: <81948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81948#issuecomment-596094614
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor bugfix update:
https://raw.githubusercontent.com/open-mpi/ompi/v4.0.x/NEWS

Build failures seem to unrelated to openmpi
Result of `nix-review pr 81948` [1](https://github.com/Mic92/nix-review)

  13 package are marked as broken and were skipped:
- libtensorflow (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.baselines (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.dm-sonnet (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.edward (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.graph_nets (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.tensorflow (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.tensorflow-build (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.tensorflow-probability (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.tensorflowWithCuda (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.tensorflowWithoutCuda (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.tflearn (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.cntk (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.cntk (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)

  32 package failed to build:
- cntk (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - ethminer (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.cntk (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.arviz (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.dask-jobqueue (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.datashader (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.dftfit (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.dm-sonnet (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.fipy (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.graph_nets (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.lammps-cython (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.optuna (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.rl-coach (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.streamz (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.stumpy (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.arviz (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.baselines (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.dask-jobqueue (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.datashader (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.dftfit (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.dm-sonnet (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.edward (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.fipy (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.graph_nets (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.lammps-cython (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.optuna (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.rl-coach (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.streamz (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.tensorflow (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.tensorflow-probability (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.tensorflowWithCuda (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.tflearn (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)

  48 package were build:
- dl-poly-classic-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - ethash (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - freecad (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - getdp (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - globalarrays (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - gromacsDoubleMpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - gromacsMpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - haskellPackages.haskell-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - hdf5-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - hpl (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - ior (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - lammps-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - migrate (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - netcdf-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - neuron-full (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - neuron-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - openmolcas (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - openmpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - parmetis (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - precice (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.fipy (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.h5py-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python27Packages.mpi4py (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.baselines (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.dask-ml (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.dask-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.dask-xgboost (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.distributed (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.edward (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.h5py-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.mpi4py (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.neuron-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.tensorflow (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.tensorflow-probability (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.tensorflowWithCuda (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python37Packages.tflearn (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.dask-ml (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.dask-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.dask-xgboost (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.distributed (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.h5py-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.mpi4py (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - python38Packages.neuron-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - quantum-espresso-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - raxml-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - scalapack (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - scotch (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
  - siesta-mpi (python27Packages.neuron-mpi ,python37Packages.tensorflow-build ,python37Packages.tensorflowWithoutCuda ,python38Packages.tensorflow-build ,python38Packages.tensorflowWithoutCuda)
