From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 15 Feb 2019 10:03:14 +0000
Message-ID: <55812.r204152956@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#pullrequestreview-204152956
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it's important to better define the goal. Is it to be able to run `manylinux1` packages, or is it to build `manylinux1` packages?

If you want to run them, I suggest instead of extending the `buildPythonPackage` to add the `autoPatchelfHook` as `setupHook` to your `manylinux` environment. That way, you can use `buildPythonPackage` with `format = "wheel";` and just add your `manylinux` env to the `buildInputs` and everything will work.

If you want to build them, well, then we need to create a function to create a wheel (split it out of `buildPythonPackage`) and disable `patchelf`.
