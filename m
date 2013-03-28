From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Thu, 28 Mar 2013 11:54:12 +0000
Message-ID: <386.c15584709@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15584709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

frozenQueue: could you find the whole failing perl build log and post it somewhere? It would almost certainly help while looking for the source of impurity, as the build script is quite verbose while checking for dependencies. It should be in `nix/var/log/drvs/_perl_`. It seems that stdenv on non-root installations is broken, which makes nix almost unusable there.
