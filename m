From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Tue, 31 Oct 2017 11:53:08 +0000
Message-ID: <30958.rc147969652@nixpkgs.nixlore.dev>
In-Reply-To: <30958.rc147936573@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.rc147936573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147969652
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

> I disagree, `callPackage` is a function, and it should come from `previous`, not `final`.

Could you explain why functions should come from `previous`? I am fairly certain that in practice this is a stylistic choice until someone wants to override some functions (and `final` looks better), that we should use `final` if they do, and it should not concern us if the referenced value is a derivation or a function . The only concern is if we can just use the final value, or if we need the previous value to implement our override of it.
