From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Tue, 11 Oct 2016 08:00:50 +0000
Message-ID: <19180.rc82741089@nixpkgs.nixlore.dev>
In-Reply-To: <19180.patch.194ac466ee5d@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev> <19180.patch.194ac466ee5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#discussion_r82741089
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/foreman/default.nix b/pkgs/tools/system/foreman/default.nix
> @@ -1,24 +1,9 @@
> [...]
> -
> -  installPhase = ''
> -    mkdir -p $out/bin
> -    makeWrapper ${env}/bin/foreman $out/bin/foreman
> -  '';
> +bundlerEnv {
> +  inherit ruby;
> +  pName = "foreman";

And here.
