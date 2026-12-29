From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 20:17:06 +0000
Message-ID: <608718.rc5090668007@nixpkgs.nixlore.dev>
In-Reply-To: <608718.patch.4c871d3a6779@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.patch.4c871d3a6779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5090668007
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229201706.BnfZvHfsTwam0s12uJIN18biskgukdays4JIG64_O7Y@z>

> diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
> @@ -58,7 +58,13 @@ assert withAudit -> stdenv.hostPlatform.isLinux;
>  assert withFIDO -> withSecurityKey;
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  inherit pname version src;
> +  inherit pname version;
> +  pos = builtins.unsafeGetAttrPos "version" args;

Probably should move this into `passthru` so it doesn't affect rebuilds.
