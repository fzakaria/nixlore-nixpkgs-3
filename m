From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: enable structuredAttrs by default
Date: Sat, 26 Dec 2026 20:26:58 +0000
Message-ID: <580477.rc5062642954@nixpkgs.nixlore.dev>
In-Reply-To: <580477.r6516892425@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev> <580477.r6516892425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477#discussion_r5062642954
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226202658._eDwCmbRqxDU3KwlexPyyKCrw6IZCs_FxT_q76cUHI4@z>

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -66,14 +66,14 @@ buildGoModule rec {
>  
>    # ldflags based on metadata from git and source
>    preBuild = ''
> -    ldflags+=" -X github.com/lightninglabs/loop.Commit=$(cat LOOP_COMMIT)"
> -    ldflags+=" -X github.com/lightninglabs/pool.Commit=$(cat POOL_COMMIT)"

This is included in https://github.com/NixOS/nixpkgs/pull/606552/ , right?
