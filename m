From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Tue, 14 Jul 2020 09:20:32 +0000
Message-ID: <83021.rc454221341@nixpkgs.nixlore.dev>
In-Reply-To: <83021.rc453988469@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.rc453988469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r454221341
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "Kerenoc";
> +    repo = "GCstar";
> +    rev = "v${version}";
> +    sha256 = "1vqfff33sssvlvsva1dflggmwl00j5p64sn1669f9wrbvjkxgpv4";
> +  };
> +
> +  perlDeps = [ perl ] ++ (with perlPackages; [

Added to `buildInputs`, thanks
