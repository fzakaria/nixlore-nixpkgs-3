From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 01:12:53 +0000
Message-ID: <74091.c561429786@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561429786
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely progress as `mlflow server` now runs inside of a nix-shell, but unfortunately, `mlflow server` still fails with the import error if run the pythonApplication outside of nix-shell. I also tried setting NIX_PYTHONPATH but this did not affect subprocess path, either.

According to @FRidh's [comment](https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-520805415), I thought that setting NIX_PYTHONPATH would append to PYTHONPATH, but *any* value that I set for `cmd_env` is unset in subprocess. Thus, subprocess `env` seems to be completely broken inside of a wrapped application.

I basically want the initialization that happens with [`mlflow` and `.mlflow-wrapped` ](https://gist.github.com/tbenst/7cb46e10b298afdcb6a657f53457988f) to also occur in my subprocess, but outside of using nix-shell have no idea how to do this. 

I suppose I could always run `mlflow` inside of a nix-shell, but that feels wrong?
