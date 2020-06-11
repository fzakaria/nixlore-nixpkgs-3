From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Thu, 11 Jun 2020 15:02:02 +0000
Message-ID: <82442.rc438852094@nixpkgs.nixlore.dev>
In-Reply-To: <82442.rc438827395@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.rc438827395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r438852094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/geonkick/default.nix b/pkgs/applications/audio/geonkick/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "iurie-sw";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0nb0q4pysgxpsm0zn5xgmb9xg2573pl8vx3b7q8pn8hr4pxrh8y2";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

Yeah, that is the case. Long long time ago nixpkgs did not allow dashes in attribute names so we omitted it. These days we are trying to move closer to upstream.
