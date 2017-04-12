From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intero-nix-shim: init at 0.1.0
Date: Wed, 12 Apr 2017 20:09:02 +0000
Message-ID: <24853.rc111247822@nixpkgs.nixlore.dev>
In-Reply-To: <24853.patch.9925c5c9b14b@nixpkgs.nixlore.dev>
References: <24853@nixpkgs.nixlore.dev> <24853.patch.9925c5c9b14b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24853#discussion_r111247822
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -689,6 +689,17 @@ self: super: {
>    # https://github.com/commercialhaskell/stack/issues/3001
>    stack = doJailbreak super.stack;
>  
> +  # It makes no sense to have intero-nix-shim in Hackage, so we publish it here only.
> +  intero-nix-shim = import (pkgs.fetchFromGitHub {
> +    owner = "michalrus";
> +    repo = "intero-nix-shim";
> +    rev = "5b3fc9aa8900ca635467b6e8f5597161303eff33";

Can you use a tag?
