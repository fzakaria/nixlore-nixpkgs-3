From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Tue, 28 Mar 2017 19:36:49 +0000
Message-ID: <22098.rc108517443@nixpkgs.nixlore.dev>
In-Reply-To: <22098.rc108480097@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.rc108480097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r108517443
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +      --replace "usr" "$PREFIX"
> +  '';
> +
> +  doCheck = false;
> +
> +  buildPhase = ''${builder}'';
> +
> +  dontStrip = true;

I believe I set this early after looking at [this bit from Arch's AUR PKGBUILD for Swift 3.02](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=swift-language&id=64da0a2688ca6e9632bf7a604ae1c4367b1a8232#n172) and never revisited seeing what broke with it disabled.  I'm not sure how to test whether this is still needed, although I can at least confirm whether stripping severely breaks things :).
