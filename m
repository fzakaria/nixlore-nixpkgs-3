From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpi4py: 1.3.1 -> 2.0.0
Date: Sat, 09 Apr 2016 16:37:38 +0000
Message-ID: <14446.c207816567@nixpkgs.nixlore.dev>
In-Reply-To: <14446@nixpkgs.nixlore.dev>
References: <14446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14446#issuecomment-207816567
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors I'm getting are of the form

```
*** An error occurred in MPI_Init_thread
*** on a NULL communicator
*** MPI_ERRORS_ARE_FATAL (processes in this communicator will now abort,
***    and potentially your MPI job)
[localhost:1018] Local abort before MPI_INIT completed successfully; not able to aggregate error messages, and not able to guarantee th
at all other processes were killed!
[localhost:01017] [[54053,21],0] ORTE_ERROR_LOG: Unreachable in file dpm_orte.c at line 523
```

and

```
Traceback (most recent call last):
  File "test/test_spawn.py", line 169, in testNoArgsMultiple
    info=INFO, root=self.ROOT)
  File "MPI/Comm.pyx", line 1599, in mpi4py.MPI.Intracomm.Spawn_multiple (src/mpi4py.MPI.c:113815)
Exception: MPI_ERR_INTERN: internal error
```

(there are lots of both of these errors)

Could it be related to the lack of network access in sandboxed environments?
