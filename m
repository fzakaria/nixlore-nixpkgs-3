From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 22:22:09 +0000
Message-ID: <15043.rc89679154@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89673113@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89673113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89679154
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -72,75 +57,9 @@ let
>    # deterministically inferred the same way.
>    nixpkgsFun = newArgs: import ./. (args // newArgs);

There should be comments to explain this, but actually I think this is OK. `config` is fine to `include`, but platform actually shouldn't be included because this function is usually called with a non-native `system`, which causes a different `platform` to be inferred. It would be bad to force the native `system`'s inferred `platform`.
