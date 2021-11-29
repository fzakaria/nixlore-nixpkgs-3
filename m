From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Bring back ceph-volume
Date: Mon, 29 Nov 2021 04:11:05 +0000
Message-ID: <78243.rc758027205@nixpkgs.nixlore.dev>
In-Reply-To: <78243.rc369431189@nixpkgs.nixlore.dev>
References: <78243@nixpkgs.nixlore.dev> <78243.rc369431189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78243#discussion_r758027205
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -136,6 +137,7 @@ in rec {
>        # for pybind/rgw to find internal dep
>        export LD_LIBRARY_PATH="$PWD/build/lib:$LD_LIBRARY_PATH"
>        # install target needs to be in PYTHONPATH for "*.pth support" check to succeed
> +      export PYTHONPATH=${ceph-python-env}/lib/python${pyVersion}/site-packages:$lib/lib/python${pyVersion}/site-packages/:$out/lib/python${pyVersion}/site-packages/

@srhb @flokli Why was this needed?

Isn't this what

```
pythonPath = [ ceph-python-env "${placeholder "out"}/${ceph-python-env.sitePackages}" ];
```

does? (I haven't found yet where exactly the usage of `pythonPath` in `mkDerivation` is implemented)

I found it confusing that we currently set both, so it would be nice to understand _why_ `pythonPath` isn't enough.
