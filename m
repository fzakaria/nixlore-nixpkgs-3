From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 15:12:39 +0000
Message-ID: <33132.rc159071306@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc159023621@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc159023621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159071306
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share}
> +    cp Rack $out/share
> +    ln -s ../share/Rack $out/bin/Rack
> +    ln -s ../share/Rack $out/bin/VCVRack
> +
> +    cp -r res     $out/share/

I don't understand what you mean by 
> having a separate derivation that installs everything to `$out` and a wrapper that links binaries from the "bare" derivation to $out/bin.

Do you mean I should install everything in `$out/share/vcvrack/` ?
