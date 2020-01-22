From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Bring back ceph-volume
Date: Wed, 22 Jan 2020 08:48:45 +0000
Message-ID: <78243.rc369431189@nixpkgs.nixlore.dev>
In-Reply-To: <78243.patch.585ac580df58@nixpkgs.nixlore.dev>
References: <78243@nixpkgs.nixlore.dev> <78243.patch.585ac580df58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78243#discussion_r369431189
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -136,6 +137,7 @@ in rec {
>        # for pybind/rgw to find internal dep
>        export LD_LIBRARY_PATH="$PWD/build/lib:$LD_LIBRARY_PATH"
>        # install target needs to be in PYTHONPATH for "*.pth support" check to succeed
> +      export PYTHONPATH=${ceph-python-env}/lib/python${pyVersion}/site-packages:$lib/lib/python${pyVersion}/site-packages/:$out/lib/python${pyVersion}/site-packages/

can we add a line here
```
# set PYTHONPATH, so the build system doesn't silently skip installing `ceph-volume`
```
?
