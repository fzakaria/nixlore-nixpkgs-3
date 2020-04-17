From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak Tensorflow Haskell bindings #2
Date: Fri, 17 Apr 2020 09:42:06 +0000
Message-ID: <85433.rc410112333@nixpkgs.nixlore.dev>
In-Reply-To: <85433.patch.b044d44b0670@nixpkgs.nixlore.dev>
References: <85433@nixpkgs.nixlore.dev> <85433.patch.b044d44b0670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85433#discussion_r410112333
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/proto-lens-0.5.1.0.patch b/pkgs/development/haskell-modules/patches/proto-lens-0.5.1.0.patch
> @@ -0,0 +1,23 @@
> +diff --git a/src/Data/ProtoLens/Encoding/Parser/Internal.hs b/src/Data/ProtoLens/Encoding/Parser/Internal.hs

Is there anyway you could pull these patches from upstream?  Normally we don't like to carry around patches here in nixpkgs if at all possible to get them from upstream.

You could always just use a PR you've opened upstream as well and pull them in with `fetchPatch`.
