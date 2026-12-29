From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 20:17:06 +0000
Message-ID: <608718.rc5090668007@nixpkgs.nixlore.dev>
In-Reply-To: <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.patch.ef3c0d97ef8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5090668007
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229201706.HJmMDhCJLUmRIJ3VixBZDVJdvj9o8WN28j48418sTr0@z>

> diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
> @@ -58,7 +58,13 @@ assert withAudit -> stdenv.hostPlatform.isLinux;
>  assert withFIDO -> withSecurityKey;
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  inherit pname version src;
> +  inherit pname version;
> +  pos = builtins.unsafeGetAttrPos "version" args;

Probably should move this into `passthru` so it doesn't affect rebuilds.
