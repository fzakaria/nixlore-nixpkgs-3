From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 19:56:31 +0000
Message-ID: <85899.rc414827059@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414522881@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414522881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414827059
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libevdev/default.nix b/pkgs/development/python-modules/libevdev/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "0.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "10gwj08kn2rs4waq7807mq34cbavgkpg8fpir8mvnba601b8q4r4";
> +  };
> +
> +  doCheck = false;

Can you add a small comment with an example? Maybe s.o can find time to debug it.
It's preferrable to run the tests if possible, so breakages caused by other python package bumps are more likely to be noticed.
