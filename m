From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Thu, 31 Oct 2019 14:45:21 +0000
Message-ID: <72366.rc341179335@nixpkgs.nixlore.dev>
In-Reply-To: <72366.patch.b856ef7c48e5@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.patch.b856ef7c48e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r341179335
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -339,6 +339,8 @@ stdenv.mkDerivation {
>        hardening_unsupported_flags+=" pic"
>      '' + optionalString targetPlatform.isMinGW ''
>        hardening_unsupported_flags+=" stackprotector"
> +    '' + optionalString targetPlatform.isWindows ''

We have so many of these we should provably move these to some attrset (not necessary now)
