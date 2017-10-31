From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Tue, 31 Oct 2017 11:44:30 +0000
Message-ID: <30958.rc147968072@nixpkgs.nixlore.dev>
In-Reply-To: <30958.rc147936573@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.rc147936573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147968072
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

@orivej Today there is not, but the reason the documentation is that way, is to make sure that we make the code written by user future-proof.  Doing the opposite would become a problem for automatic grafting.

As you mentioned, there is no difference today, but doing it as currently mentioned in the documentation will prevent the addition of issues that would have to be fixed later.
