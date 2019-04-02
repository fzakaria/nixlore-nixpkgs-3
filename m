From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Tue, 02 Apr 2019 12:44:37 +0000
Message-ID: <57947.c478978386@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-478978386
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing on master (to update to 2019.3.199), the post-installation phase fails:

```
post-installation fixup
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_rt.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_blacs_mpich_lp64.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_intel_ilp64.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_vml_avx2.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_vml_avx.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_mc.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_tbb_thread.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_core.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_vml_avx512.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_vml_mc.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_avx.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libiomp5.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libiomp5_db.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_blacs_mpich_ilp64.dylib: fixing dylib
/nix/store/spx5ibqn2wdfdib3ms52mvm72nic8sgx-mkl-2019.3.199/lib/libmkl_cdft_core.dylib: fixing dylib
builder for '/nix/store/lw62ffkis8v9advkdva616jkggmz9c9k-mkl-2019.3.199.drv' failed with exit code 1
``` 

I'll look into this.
