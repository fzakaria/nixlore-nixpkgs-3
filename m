From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pommed service: Replace broken pommed package with pommed-light
Date: Sun, 18 Dec 2016 21:12:53 +0000
Message-ID: <21267.rc92950759@nixpkgs.nixlore.dev>
In-Reply-To: <21267.patch.8ffa6c5a96a3@nixpkgs.nixlore.dev>
References: <21267@nixpkgs.nixlore.dev> <21267.patch.8ffa6c5a96a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21267#discussion_r92950759
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pommed-light/default.nix b/pkgs/os-specific/linux/pommed-light/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    sha256 = "1r2f28zqmyvzgymd0ng53hscbrq8vcqhxdnkq5dppjf9yrzn018b";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pommed.conf.mactel --replace /usr $out
> +    substituteInPlace pommed.conf.pmac --replace /usr $out
> +    substituteInPlace pommed/beep.h --replace /usr $out
> +    substituteInPlace pommed/evdev.h --replace 0262 0252

line 28: I added this substitution due to a personal bug that I had found (see https://github.com/bytbox/pommed-light/issues/31). Once a new version with a fix is published, I will remove this line. The bug probably affects a small group of people though (those with Macbook Pro 8.2)..
