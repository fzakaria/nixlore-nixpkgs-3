From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 22:41:54 +0000
Message-ID: <608718.rc5091975032@nixpkgs.nixlore.dev>
In-Reply-To: <608718.rc5090668007@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.rc5090668007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5091975032
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229224154.u1eOoUurqQUd35TpNtip06rFVfPqzOpKDocJtkqFw7k@z>

> diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
> @@ -58,7 +58,13 @@ assert withAudit -> stdenv.hostPlatform.isLinux;
>  assert withFIDO -> withSecurityKey;
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  inherit pname version src;
> +  inherit pname version;
> +  pos = builtins.unsafeGetAttrPos "version" args;

It seems to get ignored in `passthru`, but it should be fine because it doesn't end up in the derivation. `mkDerivation` uses it for `meta.position` which is read by the update script
