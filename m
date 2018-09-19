From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.plyplus: init at 0.7.5
Date: Wed, 19 Sep 2018 09:19:46 +0000
Message-ID: <46845.rc218729439@nixpkgs.nixlore.dev>
In-Reply-To: <46845.rc218522602@nixpkgs.nixlore.dev>
References: <46845@nixpkgs.nixlore.dev> <46845.rc218522602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46845#discussion_r218729439
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8766,6 +8766,8 @@ in {
>  
>    ply = callPackage ../development/python-modules/ply { };
>  
> +  PlyPlus = callPackage ../development/python-modules/PlyPlus { };

Do we not want to match the PyPI name, as with `PyChromecast`, `Pmw`, `PyWebDAV`, `APScheduler`, `CommonMark`, …?  I find it much less confusing if I can just drop the name of a Python package into my derivation without having to look up what name transformations have been done on it (`plyplus`? `plyPlus`? `ply-plus`?).
