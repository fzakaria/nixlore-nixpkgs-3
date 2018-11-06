From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ckb/ckb-next: 0.2.9 -> 0.3.2, and cleanup
Date: Tue, 06 Nov 2018 00:45:03 +0000
Message-ID: <40043.rc230967161@nixpkgs.nixlore.dev>
In-Reply-To: <40043.rc230966114@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev> <40043.rc230966114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043#discussion_r230967161
X-GitHub-Login: kierdavis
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

I'm thinking it would be more consistent to put them in `nixos/modules/rename.nix`. I feel it makes sense for that file to be the first port of call when (if?) deprecated aliases for options are eventually cleaned up.
