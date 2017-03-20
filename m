From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coursier: init at 1.0.0-M15
Date: Mon, 20 Mar 2017 10:01:42 +0000
Message-ID: <24108.rc106863820@nixpkgs.nixlore.dev>
In-Reply-To: <24108.patch.8d182a7e6b61@nixpkgs.nixlore.dev>
References: <24108@nixpkgs.nixlore.dev> <24108.patch.8d182a7e6b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24108#discussion_r106863820
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.0.0-M15-5";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/coursier/coursier/raw/v${version}/coursier";
> +    sha256 = "610c5fc08d0137c5270cefd14623120ab10cd81b9f48e43093893ac8d00484c9";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

makeWrapper belongs in nativeBuildInputs
