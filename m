From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 20:05:12 +0000
Message-ID: <578640.rc4919410729@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.bfd532044cd5@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.bfd532044cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4919410729
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,157 @@
> [...]
> +        '';
> +
> +      dontFixup = true;
> +
> +      outputHashMode = "recursive";
> +      outputHash =
> +        let
> +          inherit (finalAttrs) hash;

I don't think inheriting is meaningful here, when it's just used twice.
