From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udis86: init at 1.7.2
Date: Sat, 31 Aug 2019 11:25:27 +0000
Message-ID: <66099.rc319720796@nixpkgs.nixlore.dev>
In-Reply-To: <66099.patch.09781e81c315@nixpkgs.nixlore.dev>
References: <66099@nixpkgs.nixlore.dev> <66099.patch.09781e81c315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66099#discussion_r319720796
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/udis86/default.nix b/pkgs/development/tools/udis86/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "udis86";
> +  version = "1.7.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "vmt";
> +    repo = "udis86";
> +    rev = "v${version}";
> +    url = https://github.com/vmt/udis86/archive/v1.7.2.tar.gz;

Please replace `v1.7.2.tar.gz` with `v${version}.tar.gz` so we don't run into problems when someone forgets to update the version in 2 places.
