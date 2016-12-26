From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Mon, 26 Dec 2016 14:27:18 +0000
Message-ID: <21415.rc93870267@nixpkgs.nixlore.dev>
In-Reply-To: <21415.patch.abaf790ea915@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.patch.abaf790ea915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r93870267
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -0,0 +1,54 @@
> +{ lib, allPackages }:
> +
> +rec {
> +  # It would be nice to just use `++`, but we can't forget about the old
> +  # `basecase`. I (@Ericson2314) am tempted to use a heterogeneous list instead.
> +  extendStages = { baseCase, stageFuns }: more: {

Please document this or, if its use should be obvious from context, move it to a `let` at the top so it's not exported.
