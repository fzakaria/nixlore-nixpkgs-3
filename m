From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Fri, 20 Mar 2020 20:25:00 +0000
Message-ID: <83021.rc395873095@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r395873095
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    perlPackages.HTMLParser
> +    perlPackages.librelative
> +    perlPackages.LWPUserAgent
> +    perlPackages.Pango
> +    perlPackages.XMLSimple
> +    perlPackages.XMLParser ];
> +
> +  buildInputs = [makeWrapper] ++ perlDeps;

`makeWrapper` should be a nativeBuildInput
