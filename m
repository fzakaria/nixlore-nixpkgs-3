From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] essentia-extractor: init at 2.1_beta2
Date: Mon, 18 Nov 2019 04:06:17 +0000
Message-ID: <73589.rc347194750@nixpkgs.nixlore.dev>
In-Reply-To: <73589.patch.e7fea062cebf@nixpkgs.nixlore.dev>
References: <73589@nixpkgs.nixlore.dev> <73589.patch.e7fea062cebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73589#discussion_r347194750
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/essentia-extractor/default.nix b/pkgs/tools/audio/essentia-extractor/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      "46deb0a053b4910c4e68737a7b6556ff5360260c8f86652f91a0130445f5c949";
> +  };
> +
> +  arch = arch_table.${stdenv.system};
> +  sha = sha_table.${stdenv.system};
> +in stdenv.mkDerivation rec {
> +  pname = "essentia-extractor";
> +  version = "2.1_beta2";

We try to package the most up-to-date non-beta release of packages. In this case, it looks like 2.0.1 is the latest non-beta version. Could you switch to that?
