From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plexpy: init at 1.4.25
Date: Fri, 27 Oct 2017 11:18:39 +0000
Message-ID: <30847.rc147385608@nixpkgs.nixlore.dev>
In-Reply-To: <30847.patch.e697f10fc4e5@nixpkgs.nixlore.dev>
References: <30847@nixpkgs.nixlore.dev> <30847.patch.e697f10fc4e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30847#discussion_r147385608
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plexpy/default.nix b/pkgs/servers/plexpy/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "JonnyWong16";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0a4ynrfamlwkgqil4n61v47p21czxpjdzg0mias4kdjam2nnwnjx";
> +  };
> +
> +  phases = "unpackPhase installPhase fixupPhase";

Don't set phases. Instead, if you do not need a certain phase, you could write `buildPhase = ":";`.
