From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pommed service: Replace broken pommed package with pommed-light
Date: Sun, 18 Dec 2016 21:48:52 +0000
Message-ID: <21267.rc92951438@nixpkgs.nixlore.dev>
In-Reply-To: <21267.rc92950759@nixpkgs.nixlore.dev>
References: <21267@nixpkgs.nixlore.dev> <21267.rc92950759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21267#discussion_r92951438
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

I've removed this line on second thought, since I'm not sure whether it wouldn't break things for others.
