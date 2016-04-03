From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Sun, 03 Apr 2016 19:42:40 +0000
Message-ID: <10597.c205041635@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-205041635
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the solution to this would be to allow setting `propagatedUserEnvPkgs`. The `python.buildEnv` functions will include all `propagatedBuildInputs` to the env. I think this is wrong because this attribute describes what's needed for the package to be built. I think we should have an attribute or function that tells which packages are needed for running.

The builder for python packages can be extended to scan python imports and tell which package provides them. Test cases should probably not be installed so deps on tests wont be included. And then produce the propagated-user-env-pkgs metadata. Another option is to rename this file and patch python to process these.
I believe this would work for most packages, for others the extra attribute where runtime deps are specified is needed.
