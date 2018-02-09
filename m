From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 15:16:56 +0000
Message-ID: <34761.rc167254335@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167254335
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromBitbucket {
> +    owner = "rw_grim";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0aplb4zdpgbpmaw9qj0vr7qip9q5w7sl1m1lp1nc9jmjfij9i0hf";
> +  };
> +
> +  preConfigure = "sed -i 's/parse==/parse>=/' requirements.txt";

postPatch
