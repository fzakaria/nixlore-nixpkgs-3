From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkl: incorrect install_name on Darwin
Date: Tue, 19 Mar 2019 21:55:23 +0000
Message-ID: <57697.c474599957@nixpkgs.nixlore.dev>
In-Reply-To: <57697@nixpkgs.nixlore.dev>
References: <57697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57697#issuecomment-474599957
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the `postInstallPhase` above, `numpy` build phase succeeds, but the check phase fails:

```
/private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python3.7-numpy-1.16.1.drv-0/numpy-1.16.1/dist /private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-python3.7-numpy-1.16.1.drv-0/numpy-1.16.1
Intel MKL FATAL ERROR: Cannot load libmkl_intel_thread.dylib.
builder for '/nix/store/kkdqqdgvsjq461yb0vxy2pz004d8h3qc-python3.7-numpy-1.16.1.drv' failed with exit code 2
error: build of '/nix/store/kkdqqdgvsjq461yb0vxy2pz004d8h3qc-python3.7-numpy-1.16.1.drv' failed
```
