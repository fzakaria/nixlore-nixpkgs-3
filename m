From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sasmodels: fix build
Date: Sat, 12 May 2018 21:33:56 +0000
Message-ID: <40381.c388584575@nixpkgs.nixlore.dev>
In-Reply-To: <40381@nixpkgs.nixlore.dev>
References: <40381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40381#issuecomment-388584575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40381&attempt_id=34fc4f17-070d-4a72-8e1f-35c7aaef0a89)

Attempted: python36Packages.sasmodels, python27Packages.sasmodels, sasview

Partial log (click to expand)
```
=== C/C++ compiler error output: ===
khavkine1.cpp: In function ‘PyObject* __pyx_f_9khavkine1___pyx_unpickle_T__set_state(__pyx_obj_9khavkine1_T*, PyObject*)’:
khavkine1.cpp:1916:7: warning: ‘__pyx_t_2’ may be used uninitialized in this function [-Wmaybe-uninitialized]
   int __pyx_t_2[1];
       ^~~~~~~~~
==============================
building of '/nix/store/57yvs2z6ji0i3j7hmap49l1irn9kfc79-python2.7-Cython-0.28.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/q71h6yqffh2a9pl7ifsf21yhcn6h1dqp-python2.7-h5py-2.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lqy881qqymx314wq3qfckk3lydvycfph-sasview-4.1.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/lqy881qqymx314wq3qfckk3lydvycfph-sasview-4.1.2.drv' failed
```
