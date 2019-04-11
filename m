From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpl: init at 2.3
Date: Thu, 11 Apr 2019 08:39:35 +0000
Message-ID: <59281.c482023397@nixpkgs.nixlore.dev>
In-Reply-To: <59281@nixpkgs.nixlore.dev>
References: <59281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59281#issuecomment-482023397
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 To run the program successfully you need
1. a nix-shell with openmpi. `nix-shell -A hpl` will do for testing purposes.
2. The HPL file should be adapted for your machine: Fix lines 11 and 12 such that P * Q =< number of procs available. Eg. for lines 10-12  put this to make it work on a laptop with 2 cores:
```
2  # of process grids (P x Q)
2 1 Ps
1 2 Qs
```
3. run it with: `mpirun -np 2 result/bin/xhpl`
4. Do not be disappointed about the poor GFlop/s results. The problem sizes in the default `HPL.dat` file are way to small for modern day computers.
