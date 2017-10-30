From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overlay: doc update for self/super -> final/previous
Date: Mon, 30 Oct 2017 21:42:57 +0000
Message-ID: <30958.rc147843491@nixpkgs.nixlore.dev>
In-Reply-To: <30958.rc147691569@nixpkgs.nixlore.dev>
References: <30958@nixpkgs.nixlore.dev> <30958.rc147691569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30958#discussion_r147843491
X-GitHub-Login: disassembler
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

@orivej that makes sense to me. Updated PR to use `final.callPackage` unless @nbp disagrees and wants me to change it back.
