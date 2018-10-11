From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Thu, 11 Oct 2018 07:44:59 +0000
Message-ID: <48108.rc224346270@nixpkgs.nixlore.dev>
In-Reply-To: <48108.rc224345646@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev> <48108.rc224345646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#discussion_r224346270
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teleconsole/default.nix b/pkgs/tools/misc/teleconsole/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    # Builds for Aarch64 not possible in the current release due to
> +    # incompatibilities further up the dependency chain.
> +    # See:
> +    #  - https://github.com/gravitational/teleport/issues/679
> +    #  - https://github.com/kr/pty/issues/27
> +    meta.broken = stdenv.isAarch64;

Oh shoot - looks like I pushed without saving as I originally had that elsewhere.
