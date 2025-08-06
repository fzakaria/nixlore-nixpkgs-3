From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 08:36:59 +0000
Message-ID: <61575.c3158258908@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3158258908
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [pkgs/top-level/stage.nix: move most nixpkgs sets to variants #400351](https://github.com/NixOS/nixpkgs/pull/400351) - to move `pkgsStatic` to a variant, we need to get rid of in-tree usage of it. Its use is widespread, though - which indicates that this should not be a separate package set / variant, but a core feature.
> 
> * [busybox-static: init #341780](https://github.com/NixOS/nixpkgs/pull/341780) which is one of these cases of using `pkgsStatic` inside `pkgs`.

IIRC the reason I opened that PR was that it was actually one of the only uses of pkgsStatic in pkgs/ that was blocking moving it to a variant.  There were a handful of uses, not widespread at all.
