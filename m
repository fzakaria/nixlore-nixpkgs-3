From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: support NIX_SSL_CERT_FILE as an impureEnvVar
Date: Wed, 23 Dec 2026 14:15:54 +0000
Message-ID: <303307.rc5033756477@nixpkgs.nixlore.dev>
In-Reply-To: <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
References: <303307@nixpkgs.nixlore.dev> <303307.patch.911aa1440f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303307#discussion_r5033756477
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -94,8 +94,6 @@ stdenvNoCC.mkDerivation {
>      export HOME=$PWD
>    '';
>  
> -  GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";

After this change, `GIT_SSL_CAINFO` no longer got exported when building `fetchgit`-constructed FODs. The line in `nix-prefetch-git` setting `GIT_SSL_CAINFO` hence lost its effect.

Is this intended?
