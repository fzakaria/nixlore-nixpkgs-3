From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ckb/ckb-next: 0.2.9 -> 0.3.2, and cleanup
Date: Tue, 06 Nov 2018 00:39:06 +0000
Message-ID: <40043.rc230966114@nixpkgs.nixlore.dev>
In-Reply-To: <40043.patch.de009133d4a9@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev> <40043.patch.de009133d4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043#discussion_r230966114
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ckb-next.nix b/nixos/modules/hardware/ckb-next.nix
> @@ -3,17 +3,22 @@
> [...]
>  
>  in
>    {
> -    options.hardware.ckb = {
> +    imports = [
> +      (mkRenamedOptionModule ["hardware" "ckb" "enable"] ["hardware" "ckb-next" "enable"])
> +      (mkRenamedOptionModule ["hardware" "ckb" "package"] ["hardware" "ckb-next" "package"])
> +    ];

Oops, looks like I missed those renames. I personally don't mind if those are kept local to the relevant module, but it looks like most renames are in `nixos/modules/rename.nix`.

I wouldn't hold back the change on account of that, though let's say what you yourself think about it, and if others have a strong opinion about that.
