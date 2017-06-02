From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Overlays
Date: Fri, 02 Jun 2017 16:59:26 +0000
Message-ID: <26321.rc119904755@nixpkgs.nixlore.dev>
In-Reply-To: <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
References: <26321@nixpkgs.nixlore.dev> <26321.patch.e407ddb09bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26321#discussion_r119904755
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/overlays.xml b/doc/overlays.xml
> @@ -96,4 +96,68 @@ overridden and/or new packages.</para>
> [...]
> +  newpkgs = import pkgs.path { overlays = [ (pkgsself: pkgssuper: {
> +    nixcloud-backend  = pkgs.callPackage nc-backend { inherit newpkgs; };
> +    nixcloud-frontend = pkgs.callPackage "${nc-frontend}/release.nix" {
> +      inherit nixcloud-editor;
> +    };
> +  } ) ]; };
> +in newpkgs
> +</programlisting>

Thanks, I think code snippets like this are helpful 👍
