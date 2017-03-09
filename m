From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nltk: init at 3.2.2
Date: Thu, 09 Mar 2017 12:45:40 +0000
Message-ID: <23659.rc105154415@nixpkgs.nixlore.dev>
In-Reply-To: <23659.patch.1fa6ecb48d82@nixpkgs.nixlore.dev>
References: <23659@nixpkgs.nixlore.dev> <23659.patch.1fa6ecb48d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23659#discussion_r105154415
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk.nix b/pkgs/development/python-modules/nltk.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "3.2.2";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/n/nltk/nltk-${version}.tar.gz";
> +    sha256 = "13m8i393h5mhpyvh5rghxxpax3bscv8li3ynwfdiq0kh8wsdndqv";
> +  };
> +
> +  buildInputs = [ six ];

Is six only required at build time? If not it should be in `propagatedBuildInputs` instead.
