From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helmsman: init at 3.3.0
Date: Wed, 29 Apr 2020 17:44:27 +0000
Message-ID: <86328.rc417497086@nixpkgs.nixlore.dev>
In-Reply-To: <86328.patch.2f498860b56f@nixpkgs.nixlore.dev>
References: <86328@nixpkgs.nixlore.dev> <86328.patch.2f498860b56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86328#discussion_r417497086
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmsman/default.nix b/pkgs/applications/networking/cluster/helmsman/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Praqma";
> +    repo = "helmsman";
> +    rev = "v${version}";
> +    sha256 = "0i7sg3iwxb07gjxcz6chpdcx3fqykzldmf7s1c9m02hkps910ca8";
> +  };
> +
> +  goPackagePath = "github.com/Praqma/helmsman";

`goPackagePath` is required for legacy `buildGoPackage`, but no longer for `buildGoModule`.
