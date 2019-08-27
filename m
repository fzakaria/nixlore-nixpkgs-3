From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libargon2: fixed cross-compilation
Date: Tue, 27 Aug 2019 01:07:30 +0000
Message-ID: <67490.rc317856562@nixpkgs.nixlore.dev>
In-Reply-To: <67490.patch.06073ae7df9f@nixpkgs.nixlore.dev>
References: <67490@nixpkgs.nixlore.dev> <67490.patch.06073ae7df9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67490#discussion_r317856562
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libargon2/default.nix b/pkgs/development/libraries/libargon2/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0p4ry9dn0mi9js0byijxdyiwx74p1nr8zj7wjpd1fjgqva4sk23i";
>    };
>  
> +  # Fix cross-compilation
> +  patchPhase = ''

Please add a note to remove the patch when your issue has been merged + released. Also, we prefer to not keep patches in our tree but instead reference them from upstream, like so:
```
  patches = [
    # TODO: remove when https://github.com/P-H-C/phc-winner-argon2/pull/277 is merged + released
    (fetchpatch {
      url = "https://github.com/P-H-C/phc-winner-argon2/commit/cd1c1d8d204e4ec4557e358013567c097cb70562.patch";
      sha256 = "169pyplxlbznxkacpssbj9aanh24bqfgff47ar8zgdqs31174xip";
    })
  ];
```
