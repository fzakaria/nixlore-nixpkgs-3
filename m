From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Tue, 11 Oct 2016 08:00:40 +0000
Message-ID: <19180.rc82741068@nixpkgs.nixlore.dev>
In-Reply-To: <19180.patch.830c75b5e79a@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev> <19180.patch.830c75b5e79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#discussion_r82741068
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/riemann-dash/default.nix b/pkgs/servers/monitoring/riemann-dash/default.nix
> @@ -1,21 +1,9 @@
> [...]
> -  inherit name;
> -  buildCommand = ''
> -    mkdir -p $out/bin
> -    ln -s ${env}/bin/riemann-dash $out/bin/riemann-dash
> -  '';
> +bundlerEnv {
> +  inherit ruby;
> +  pName = "riemann-dash";

Same here.
