From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.tblib: 1.3.2 -> 1.4.0
Date: Tue, 20 Aug 2019 18:03:10 +0000
Message-ID: <67104.r277343678@nixpkgs.nixlore.dev>
In-Reply-To: <67104@nixpkgs.nixlore.dev>
References: <67104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67104#pullrequestreview-277343678
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (2 packages are broken on master)
diff LGTM

```
[8 built (2 failed), 64 copied (584.6 MiB), 128.0 MiB DL]
error: build of '/nix/store/asckcglbj1pvkm96r81kj1k3bfv84siy-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67104
2 package failed to build:
python37Packages.datashader python37Packages.streamz

7 package were build:
python27Packages.tblib python37Packages.dask-jobqueue python37Packages.dask-mpi python37Packages.dask-xgboost python37Packages.distributed python37Packages.stumpy python37Packages.tblib
```
master
```
$ nix build -f . python37Packages.datashader python37Packages.streamz
builder for '/nix/store/ldghx6yhsm833a61j7k747a21jvvrflr-python3.7-datashader-0.7.0.drv' failed with exit code 1; last 10 log lines:
 ...
  ERROR: No matching distribution found for distributed>=2.0; extra == "complete" (from dask[complete]>=0.18.0->datashader==0.7.0)
[0 built (1 failed), 2 copied (3.7 MiB), 0.8 MiB DL]
error: build of '/nix/store/hvjlvmz4vihqvhikw3psdlpr7fazsvdl-python3.7-streamz-0.5.1.drv', '/nix/store/ldghx6yhsm833a61j7k747a21jvvrflr-python3.7-datashader-0.7.0.drv' failed
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
