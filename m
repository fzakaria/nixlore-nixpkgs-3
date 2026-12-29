From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 23:09:41 +0000
Message-ID: <608718.rc5092186730@nixpkgs.nixlore.dev>
In-Reply-To: <608718.rc5090668007@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.rc5090668007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5092186730
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229230941.E3JaDxN8EAlDBGfT8IbdEiwa7KkTahtM0J8vak81Vlo@z>

> diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
> @@ -58,7 +58,13 @@ assert withAudit -> stdenv.hostPlatform.isLinux;
>  assert withFIDO -> withSecurityKey;
>  
>  stdenv.mkDerivation (finalAttrs: {
> -  inherit pname version src;
> +  inherit pname version;
> +  pos = builtins.unsafeGetAttrPos "version" args;

Oh interesting, did not know. Makes sense, though.
