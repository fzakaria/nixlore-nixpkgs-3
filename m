From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Thu, 08 Aug 2019 03:15:24 +0000
Message-ID: <66249.rc311841308@nixpkgs.nixlore.dev>
In-Reply-To: <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311841308
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    fetchurl {
> +      url = "https://github.com/unisonweb/unison/releases/download/release/${milestone_id}/unison-linux64.tar.gz";
> +      sha256 = "1iwynqnp1i39pyq9wc01x7y22y1qa0rrjlx40jjdgnj23y1r6jk4";
> +    };
> +
> +  # The tarball is just the prebuilt binary, in the archive root.
> +  sourceRoot = ".";
> +  phases = "unpackPhase installPhase fixupPhase";

```suggestion
  dontBuild = true;
  dontConfigure = true;
```
