From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow: undefined symbols in python3.7/site-packages/tensorflow_core/contrib/tensor_forest/python/ops/_model_ops.so
Date: Wed, 15 Jan 2020 14:35:39 +0000
Message-ID: <77626.c574686786@nixpkgs.nixlore.dev>
In-Reply-To: <77626@nixpkgs.nixlore.dev>
References: <77626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77626#issuecomment-574686786
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bisect run just finished;
```
3c3ac19c43ef1b8b7459f9da1d0d5bd8fcc42fda is the first bad commit
commit 3c3ac19c43ef1b8b7459f9da1d0d5bd8fcc42fda           
Author: Roger Qiu <roger.qiu@polyhack.io>      
Date:   Thu Jan 24 15:44:34 2019 +1100           
                                                          
    dvc: init at 0.24.3                                   
                             
 .../version-management/dvc/default.nix             | 65 ++++++++++++++++++++++
 .../version-management/dvc/dvc-daemon.patch        | 21 +++++++
 pkgs/top-level/all-packages.nix                    |  9 +++
 3 files changed, 95 insertions(+)               
 create mode 100644 pkgs/applications/version-management/dvc/default.nix
 create mode 100644 pkgs/applications/version-management/dvc/dvc-daemon.patch
bisect run success   
```
The bisect log and the test script that I used are here:
https://gist.github.com/andir/f4aec736acb7c1c25d98bd8b46de8918
Note: There were a bazillion commits on which the tensorflow package couldn't even be built. So it might be a totally different change.

I just realized that somewhere python36 was beind marked as unsupported for tensorflow and that I wasn't building the proper python package in the build step in my script. I'll rerun this with slightly adjusted parameters to see what that yields. Hopefully most intermediate results will still be cached..
