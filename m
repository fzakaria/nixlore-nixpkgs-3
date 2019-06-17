From: "jamtrott" <jamtrott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Mon, 17 Jun 2019 12:45:37 +0000
Message-ID: <55358.rc294278932@nixpkgs.nixlore.dev>
In-Reply-To: <55358.rc255295961@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev> <55358.rc255295961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#discussion_r294278932
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/petsc4py/default.nix b/pkgs/development/python-modules/petsc4py/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    python
> +    cython
> +    numpy
> +    petsc
> +    openmpi
> +    openssh
> +    mpi4py
> +  ];

Sorry for taking so long before getting back to this.  Anyway, I've pushed another couple of commits that address the issues you raise.

Both `cython` and `numpy` should be fixed now.

The dependency on `openssh` is needed to avoid tests from failing when using `openmpi`. This looks to me like a common pattern, and you will find the same in, for example, `pkgs/development/python-modules/mpi4py/default.nix`.

For reference, the test failures without openssh look something like this:

```
running install tests
running test
--------------------------------------------------------------------------
The value of the MCA parameter "plm_rsh_agent" was set to a path
that could not be found:

  plm_rsh_agent: ssh : rsh

Please either unset the parameter, or check that the path is correct
--------------------------------------------------------------------------
[srl-login1:13710] [[INVALID],INVALID] FORCE-TERMINATE AT Not found:-13 - error plm_rsh_component.c(327)
[srl-login1:13710] *** Process received signal ***
[srl-login1:13710] Signal: Segmentation fault (11)
[srl-login1:13710] Signal code: Address not mapped (1)
[srl-login1:13710] Failing at address: (nil)
[srl-login1:13710] [ 0] /nix/store/fivq0nbggp4y8mhy3ixprqd7qyn1hy2j-glibc-2.27/lib/libpthread.so.0(+0x11ed0)[0x1555532aeed0]
[srl-login1:13710] *** End of error message ***
[srl-login1:13707] [[INVALID],INVALID] ORTE_ERROR_LOG: Unable to start a daemon on the local node in file ess_singleton_module.c at line 532
[srl-login1:13707] [[INVALID],INVALID] ORTE_ERROR_LOG: Unable to start a daemon on the local node in file ess_singleton_module.c at line 166
--------------------------------------------------------------------------
It looks like orte_init failed for some reason; your parallel process is
likely to abort.  There are many reasons that a parallel process can
fail during orte_init; some of which are due to configuration or
environment problems.  This failure appears to be an internal failure;
here's some additional information (which may only be relevant to an
Open MPI developer):

  orte_ess_init failed
  --> Returned value Unable to start a daemon on the local node (-127) instead of ORTE_SUCCESS
--------------------------------------------------------------------------
--------------------------------------------------------------------------
It looks like MPI_INIT failed for some reason; your parallel process is
likely to abort.  There are many reasons that a parallel process can
fail during MPI_INIT; some of which are due to configuration or environment
problems.  This failure appears to be an internal failure; here's some
additional information (which may only be relevant to an Open MPI
developer):

  ompi_mpi_init: ompi_rte_init failed
  --> Returned "Unable to start a daemon on the local node" (-127) instead of "Success" (0)
--------------------------------------------------------------------------
*** An error occurred in MPI_Init_thread
*** on a NULL communicator
*** MPI_ERRORS_ARE_FATAL (processes in this communicator will now abort,
***    and potentially your MPI job)
[srl-login1:13707] Local abort before MPI_INIT completed completed successfully, but am not able to aggregate error messages, and not able to guarantee that all other processes were killed!
builder for '/nix/store/5h917aj1lxgxj4vpq1h5zn3ncpnarr32-python2.7-petsc4py-3.10.1.drv' failed with exit code 1
error: build of '/nix/store/5h917aj1lxgxj4vpq1h5zn3ncpnarr32-python2.7-petsc4py-3.10.1.drv' failed
```
