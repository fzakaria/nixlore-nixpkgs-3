From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: editable installation mode for multiple packages
Date: Fri, 26 Feb 2016 18:51:44 +0000
Message-ID: <11957.c189421573@nixpkgs.nixlore.dev>
In-Reply-To: <11957@nixpkgs.nixlore.dev>
References: <11957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11957#issuecomment-189421573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is something I really need a solution for but never actually continued with trying to fix.

My idea is to have `shellHook` in `python.buildEnv` that, when `editableLibs` is passed, will install those specified libs in editable mode, in the same way as `buildPythonPackage` does it now for an individual package. Packages that were not passed to `editableLibs` will still go via the store whereas those that are specified would not.
