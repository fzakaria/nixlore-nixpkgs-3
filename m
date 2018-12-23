From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse build failed on hydra (transiently)
Date: Sun, 23 Dec 2018 12:06:38 +0000
Message-ID: <52709.c449632137@nixpkgs.nixlore.dev>
In-Reply-To: <52709@nixpkgs.nixlore.dev>
References: <52709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52709#issuecomment-449632137
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full error message is:
```
[ 89%] Building C object CMakeFiles/graphblas_static.dir/Source/Generated/GB_AxB__times_isle_uint8.c.o
/build/SuiteSparse/GraphBLAS/Source/Generated/GB_AxB__times_isle_uint8.c: In function 'GB_AdotB__times_isle_uint8':
/build/SuiteSparse/GraphBLAS/Source/Generated/GB_AxB__times_isle_uint8.c:457:1: internal compiler error: Segmentation fault
 }
 ^
Please submit a full bug report,
with preprocessed source if appropriate.
See <https://gcc.gnu.org/bugs/> for instructions.
```
So, GCC is asking for the bug report because the compiler has segfaulted. I don't think that's warranted here; it's probably a problem with Hydra.
