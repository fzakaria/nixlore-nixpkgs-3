From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Backport fixes to Dask and Distributed to release-18.09
Date: Thu, 31 Jan 2019 04:03:48 +0000
Message-ID: <54974.c459207030@nixpkgs.nixlore.dev>
In-Reply-To: <54974@nixpkgs.nixlore.dev>
References: <54974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54974#issuecomment-459207030
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that the import works:

```
nix-shell -I nixpkgs=$(pwd) -p "python3.withPackages (ps: with ps; [ dask distributed ])" --run "python -c 'import dask.distributed'"
```
