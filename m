From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix x509-system on mojave
Date: Tue, 02 Oct 2018 19:19:48 +0000
Message-ID: <47676.rc222079560@nixpkgs.nixlore.dev>
In-Reply-To: <47676.patch.300ff965ae3e@nixpkgs.nixlore.dev>
References: <47676@nixpkgs.nixlore.dev> <47676.patch.300ff965ae3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47676#discussion_r222079560
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -132,7 +132,7 @@ self: super: builtins.intersectAttrs super {
>      then let inherit (pkgs.darwin) security_tool;
>        in pkgs.lib.overrideDerivation (addBuildDepend super.x509-system security_tool) (drv: {
>          postPatch = (drv.postPatch or "") + ''
> -          substituteInPlace System/X509/MacOS.hs --replace security ${security_tool}/bin/security
> +          substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security

could you add a FIXME comment or something
