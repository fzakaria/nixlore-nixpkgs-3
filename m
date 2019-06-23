From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Sun, 23 Jun 2019 23:23:02 +0000
Message-ID: <63551.rc296502725@nixpkgs.nixlore.dev>
In-Reply-To: <63551.patch.725e2793dd1c@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.patch.725e2793dd1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r296502725
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "100600401";
> +
> +  src = fetchurl {
> +    url = "http://download.roonlabs.com/updates/stable/RoonServer_linuxx64_${version}.tar.bz2";
> +    sha256 = "121mmdh35q4bpgsqhcps6a6q1f4ld9v4hq9gp181bf2n779pk8sh";
> +  };
> +
> +  installPhase = ''

please ```runHook preInstall``` (and postInstall at the end of the phase) when overriding the whole phase. This just makes things nicer for someone else who wants to make minor adjustments.
