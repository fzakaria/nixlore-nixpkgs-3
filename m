From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geonkick: init at 2.3.3
Date: Thu, 11 Jun 2020 14:54:25 +0000
Message-ID: <82442.rc438846627@nixpkgs.nixlore.dev>
In-Reply-To: <82442.rc438827395@nixpkgs.nixlore.dev>
References: <82442@nixpkgs.nixlore.dev> <82442.rc438827395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82442#discussion_r438846627
X-GitHub-Login: magnetophon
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

I keep hitting this one, I'll change it.  

When I made the package I searched for both options, found that pkgconfig is used way more, so I figured it was the correct one.

I guess nobody is willing to comb trough 7635 instances of ``pkgconfig`` and replace most, but not all, right?  Or is there another reason it is used more?
