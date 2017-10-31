From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Tue, 31 Oct 2017 09:45:09 +0000
Message-ID: <30958.rc147936573@nixpkgs.nixlore.dev>
In-Reply-To: <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.patch.5d5927f59faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147936573
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -88,35 +88,37 @@ as <filename>overlays.nix</filename> and imported as the value of <literal>nixpk
> [...]
> -  boost = super.boost.override {
> -    python = self.python3;
> +  boost = previous.boost.override {
> +    python = final.python3;
>    };
> -  rr = super.callPackage ./pkgs/rr {
> -    stdenv = self.stdenv_32bit;
> +  rr = final.callPackage ./pkgs/rr {

`callPackage` is a function, which it-self captures `self` to provide the packages to the package, and using it through `self` will go through the fix-point twice.
