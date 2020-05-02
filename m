From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Sat, 02 May 2020 08:37:49 +0000
Message-ID: <84826.c622879608@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-622879608
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It also means that we are not using the versions of dependencies that were tested by upstream.

This is trading potential bugs for potential security issues, which is a massive problem with these lock formats. If we do not handle those issues, then what advantage do we as integrator still offer? By blindly using lock files we're no better than those using Docker images with outdated/insecure versions of software. Granted, we can't be expected to fix all of this, but we should not ignore that.

> That being said, it might be possible to generate a big index of all the dependencies and gain some compression by doing that.

Looking at the contents of a go2nix `deps.nix` file, it seems reasonable to me to have a *single* file with a mapping which all Nixpkgs `buildGoPackage` / `buildGoModule` packages use. The mapping keys contain `goPackagepath` and `rev` so multiple versions can be allowed. Is this as future optimization possible? Note I am not familiar with Go at all.
