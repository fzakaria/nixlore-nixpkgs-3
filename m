From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: clarify Git version
Date: Mon, 08 May 2017 17:28:41 +0000
Message-ID: <25615.rc115305036@nixpkgs.nixlore.dev>
In-Reply-To: <25615.patch.f8d05e8f0669@nixpkgs.nixlore.dev>
References: <25615@nixpkgs.nixlore.dev> <25615.patch.f8d05e8f0669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25615#discussion_r115305036
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>      url = "https://www.github.com/openmvg/openmvg.git";
>  
>      # Tag v1.1
> -    rev = "f5ecb48";
> +    rev = "refs/tags/${version}";

Can you build this with `nix-build -A openmvg.src --check`? I think this should be `refs/tags/v${version}`
