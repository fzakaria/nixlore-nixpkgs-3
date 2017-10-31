From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Tue, 31 Oct 2017 11:36:51 +0000
Message-ID: <30958.rc147965681@nixpkgs.nixlore.dev>
In-Reply-To: <30958.rc147936573@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.rc147936573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147965681
X-GitHub-Login: orivej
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

This does not make sense to me. For the interpreter the fix point is not a loop, and there is no such thing as the count of goes through the fix point. (Here is an accurate enough model of the internal states of a straightforward interpreter of the nix language that illustrates this: https://gist.github.com/orivej/5fddcf792dfa37a5bfa16d9a95fe70fa .) Using `final` is in no way less computationally efficient than using `previous`. When `callPackage` is not overridden in a future overlay, `final.callPackage` is exactly the same as `previous.callPackage`, but the choice of the former is more obvious.
