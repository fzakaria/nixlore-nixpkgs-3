From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark yarn2nix broken w/ message
Date: Mon, 28 May 2018 15:45:22 +0000
Message-ID: <41182.rc191236148@nixpkgs.nixlore.dev>
In-Reply-To: <41182.patch.ac404fd9e714@nixpkgs.nixlore.dev>
References: <41182@nixpkgs.nixlore.dev> <41182.patch.ac404fd9e714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41182#discussion_r191236148
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -448,6 +448,9 @@ self: super: {
>    rematch = dontCheck super.rematch;            # https://github.com/tcrayford/rematch/issues/5
>    rematch-text = dontCheck super.rematch-text;  # https://github.com/tcrayford/rematch/issues/6
>  
> +  # Should not appear in nixpkgs yet (broken anyway)
> +  yarn2nix = throw "yarn2nix is not yet packaged for nixpkgs. See https://github.com/Profpatsch/yarn2nix#yarn2nix";

What will that `throw` do on a Hydra server trying to evaluate the package set?
