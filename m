From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Mon, 20 Oct 2025 17:57:32 +0000
Message-ID: <453923.rc2445726628@nixpkgs.nixlore.dev>
In-Reply-To: <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev> <453923.patch.65ac888ccc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#discussion_r2445726628
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251020175732.4K5G6-D07hPBbRwsXP6jLcWymVgxv4Ul4LCNdopmqi4@z>

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -1412,21 +1406,38 @@ rec {
>  
>    # Wrapper around `streamNixShellImage` to build an image from the result.
>    #
> +  # Deprecated. Use `streamNixShellImage` + `writeImageStream` instead.

Do we need to wrap deprecated function bodies in `lib.warn`?
