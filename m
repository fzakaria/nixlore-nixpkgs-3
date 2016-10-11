From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Tue, 11 Oct 2016 08:00:28 +0000
Message-ID: <19180.rc82741036@nixpkgs.nixlore.dev>
In-Reply-To: <19180.patch.80d4117a8c24@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev> <19180.patch.80d4117a8c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#discussion_r82741036
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/travis/default.nix b/pkgs/development/tools/misc/travis/default.nix
> @@ -1,29 +1,14 @@
> [...]
> -
> -  installPhase = ''
> -    mkdir -p $out/bin
> -    ln -s ${env}/bin/travis $out/bin/travis
> -  '';
> +bundlerEnv {
> +  inherit ruby;
> +  pName = "travis";

shouldn't that be `pname`?
