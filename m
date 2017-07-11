From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Tue, 11 Jul 2017 10:25:53 +0000
Message-ID: <27209.rc126651106@nixpkgs.nixlore.dev>
In-Reply-To: <27209.patch.77cfb96fb177@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev> <27209.patch.77cfb96fb177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#discussion_r126651106
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -871,4 +871,9 @@ self: super: {
>      postInstall = "rm $out/bin/mkReadme && rmdir $out/bin";
>    });
>  
> +  # These claim to have executables, but don't

I don't believe that this is the right approach. Instead, that issue must be fixed in cabal2nix. The tool should simply not consider executables that have `buildable = false` when generating the appropriate Nix expression. I'll fix that ASAP and re-generate hackage-packages.nix. Anyhow, please don't include these changes in this PR.
