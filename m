From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: enable structuredAttrs by default
Date: Sun, 27 Dec 2026 10:25:10 +0000
Message-ID: <580477.rc5065756712@nixpkgs.nixlore.dev>
In-Reply-To: <580477.rc5062673187@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev> <580477.rc5062673187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477#discussion_r5065756712
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227102510.Z1UQzlrfo3DWllmP85cPm92eAtdj6z7k9KuzjUJCoqk@z>

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -331,6 +333,7 @@ lib.extendMkDerivation {
>          '';
>  
>        strictDeps = true;
> +      inherit __structuredAttrs;

Yeah, makes sense - I now remember I actually held the Python PR back for master as well :)
