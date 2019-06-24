From: "Steell" <Steell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Mon, 24 Jun 2019 20:12:50 +0000
Message-ID: <63551.rc296895228@nixpkgs.nixlore.dev>
In-Reply-To: <63551.rc296502776@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.rc296502776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r296895228
X-GitHub-Login: Steell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchurl {
> +    url = "http://download.roonlabs.com/updates/stable/RoonServer_linuxx64_${version}.tar.bz2";
> +    sha256 = "121mmdh35q4bpgsqhcps6a6q1f4ld9v4hq9gp181bf2n779pk8sh";
> +  };
> +
> +  installPhase = ''
> +    # Check script
> +    sed -i '3i PATH=$PATH:${cifs-utils}/bin:${ffmpeg}/bin:${libav}/bin' check.sh

I'm going to continue using `sed` for now since I'm also using it to edit the contents of the script, but I may update in the future if maintenance becomes burdensome.

Updated to use `lib.makeBinPath`
