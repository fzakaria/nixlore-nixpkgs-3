From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub: Fix running locally
Date: Fri, 29 Mar 2019 17:58:42 +0000
Message-ID: <58542.c478093517@nixpkgs.nixlore.dev>
In-Reply-To: <58542@nixpkgs.nixlore.dev>
References: <58542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58542#issuecomment-478093517
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in a way this pull request isn't the "correct" fix either because notebook is just an optional dependency, not required by JupyterHub except in some cases.

We usually include optional dependencies if it's requested.
Alternatively, we could add a top-level attribute using `toPythonApplication` and override the jupyterhub derivation used. Then, people won't have the optional dependency of they only use it as a library.
