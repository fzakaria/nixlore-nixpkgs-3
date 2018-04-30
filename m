From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-18.03] slurm: 17.11.3 -> 17.11.5 (Fix CVE-2018-7033)
Date: Mon, 30 Apr 2018 01:56:42 +0000
Message-ID: <39688.c385300626@nixpkgs.nixlore.dev>
In-Reply-To: <39688@nixpkgs.nixlore.dev>
References: <39688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39688#issuecomment-385300626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39688&attempt_id=67d64187-340a-481f-982d-88a6e82515a4)

Attempted: python3Packages.pyslurm

Partial log (click to expand)
```
pyslurm/pyslurm.c:72585:22: note: '__pyx_v_acct_tres_rec.id' was declared here
   slurmdb_tres_rec_t __pyx_v_acct_tres_rec;
                      ^~~~~~~~~~~~~~~~~~~~~
gcc -pthread -shared build/temp.linux-aarch64-3.6/pyslurm/pyslurm.o -L -L/slurm -L/nix/store/pipzarm6j8gn3sk87iw89sl44gy89wn1-python3-3.6.5/lib -Wl,--enable-new-dtags,-R/ -Wl,--enable-new-dtags,-R/slurm -lslurmdb -lslurm -lpython3.6m -o /build/source/pyslurm/pyslurm.cpython-36m-aarch64-linux-gnu.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ddq2ynw428f2lyszwv9j4vb8hbnzkjqn-python3.6-pyslurm-20180427
```
