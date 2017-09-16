From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpi4py: disabling tests
Date: Sat, 16 Sep 2017 14:57:31 +0000
Message-ID: <29427.c329973489@nixpkgs.nixlore.dev>
In-Reply-To: <29427@nixpkgs.nixlore.dev>
References: <29427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29427#issuecomment-329973489
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of sandboxing. Ran without sandboxing enabled locally. I did have to rename a library in a test to get it to pass as well because of https://bitbucket.org/mpi4py/mpi4py/issues/28/test_dltestdl-test-failure

```
running install tests
running test
[0@sarov] Python 2.7 (/nix/store/c2fpgdv9iw81gh1pb7sfgasirpr35ymf-python-2.7.13/bin/python2.7)
[0@sarov] MPI 3.0 (Open MPI 1.10.7)
[0@sarov] mpi4py 2.0.0 (build/lib.linux-x86_64-2.7/mpi4py)
...................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 1027 tests in 3.659s

OK
/nix/store/7cgq0pblw83qg1y8hinlzqn53asfzad5-python2.7-mpi4py-2.0.0

```
