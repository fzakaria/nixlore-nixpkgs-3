From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Thu, 05 Dec 2019 00:21:07 +0000
Message-ID: <74091.c561907602@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561907602
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> personally, i would move mflow out of python-packages, and use `buildPythonApplication` instead. It would solve most of your issues.

I am using `mlflow = with python3Packages; toPythonApplication mlflow;` in `all-packages.nix`; ~~would `buildPythonApplication` do something different? If so, I suppose I could make a separate nix derivation for python-modules and the application itself.~~ In order to use mlflow, need both A) a server running via `mlflow server` and B) need to `import mlflow` in your python code.

Edit: no difference in behavior using `buildPythonApplication`. subprocess is still broken and cannot pass PYTHONPATH. I think the current solution is only viable option given the current site-initialization approach in nixpkgs.

here's the branch for buildPythonApplication: https://github.com/tbenst/nixpkgs/tree/mlflow-app
