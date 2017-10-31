From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Tue, 31 Oct 2017 09:43:20 +0000
Message-ID: <30958.rc147936160@nixpkgs.nixlore.dev>
In-Reply-To: <30958.rc147691569@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.rc147691569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147936160
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -88,35 +88,37 @@ as <filename>overlays.nix</filename> and imported as the value of <literal>nixpk
> [...]
> -    python = self.python3;
> +  boost = previous.boost.override {
> +    python = final.python3;
>    };
> -  rr = super.callPackage ./pkgs/rr {
> -    stdenv = self.stdenv_32bit;
> +  rr = previous.callPackage ./pkgs/rr {
> +    stdenv = final.stdenv_32bit;

I disagree, `callPackage` is a function, and it should come from `previous`, not `final`.
