From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.8.1
Date: Sun, 08 Jul 2018 14:12:50 +0000
Message-ID: <43219.rc200841998@nixpkgs.nixlore.dev>
In-Reply-To: <43219.patch.268cef24903f@nixpkgs.nixlore.dev>
References: <43219@nixpkgs.nixlore.dev> <43219.patch.268cef24903f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43219#discussion_r200841998
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,38 +1,28 @@
> [...]
> -  postInstall = ''
> -    mkdir -p $out/bin $out/libexec
> -    mv $out/bin/*.py $out/libexec
> -    makeWrapper "$out/libexec/dkimverify.py" $out/bin/dkimverify
> -    makeWrapper "$out/libexec/dkimsign.py" $out/bin/dkimsign
> -    makeWrapper "$out/libexec/arcverify.py" $out/bin/arcverify
> -    makeWrapper "$out/libexec/arcsign.py" $out/bin/arcsign
> -    makeWrapper "$out/libexec/dknewkey.py" $out/bin/dknewkey

Don't you want to rename the executables any more?
