From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Thu, 31 Dec 2020 00:59:38 +0000
Message-ID: <83579.rc550368223@nixpkgs.nixlore.dev>
In-Reply-To: <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r550368223
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  patchPhase = ''
> +    patchShebangs ./dpf/utils/generate-ttl.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/lv2
> +    #mkdir -p $out/lib/dssi

Randomly commented-out stuff, and this `installPhase` in general: Please add some comments that describe what's (not) copied and why.

I suspect from `"BUILD_DSSI=false"` above that it doesn't build and you might want it to build in the future -- a comment on `"BUILD_DSSI=false"` might be excellent for that (you may also want to make the `makeFlags` above multi-line to best be able to place your comment).
