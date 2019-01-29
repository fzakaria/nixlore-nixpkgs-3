From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python dask and distributed has an import error on 18.09-small
Date: Tue, 29 Jan 2019 13:31:43 +0000
Message-ID: <54875.c458540252@nixpkgs.nixlore.dev>
In-Reply-To: <54875@nixpkgs.nixlore.dev>
References: <54875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54875#issuecomment-458540252
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is way easer to reproduce using
```bash
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/06808d4a14017e4e1a3cbc20d50644549710286f.tar.gz -p "python3.withPackages (ps: with ps; [ dask distributed ])" --run "python -c 'import dask.distributed'"
```
`git bisect` hints at commit 4f70170f8ab2b97f371f018e89e157219d22dcb6 being the first one after which this is working properly. If you need this, please open a PR backporting that commit to the `release-18.09` branch.
