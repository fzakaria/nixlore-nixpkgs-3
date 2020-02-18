From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Tue, 18 Feb 2020 14:33:37 +0000
Message-ID: <80269.rc380708624@nixpkgs.nixlore.dev>
In-Reply-To: <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev> <80269.patch.cc5ba544dad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#discussion_r380708624
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6383,7 +6383,7 @@ in {
>  
>    maildir-deduplicate = callPackage ../development/python-modules/maildir-deduplicate { };
>  
> -  mps-youtube = callPackage ../development/python-modules/mps-youtube { };
> +  mps-youtube = throw "mps-youtube has moved to all-packages, and is no longer available as a python module.";

would love to do this, but we really need an `removed-python.nix`.
I don't think this should be a `throw` though, `mps-youtube` and `python3Packages.mps-youtube` should be equivalent, and I have no reason to believe anyone used it as a module.

I would suggest the following
```suggestion
  mps-youtube = pkgs.mps-youtube;
```

but we really shouldn't be having aliases in `python-packages.nix`, we'd have the same situation that created `aliases.nix` in the first place.
