From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 07:32:32 +0000
Message-ID: <45638.rc212888496@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc212812399@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc212812399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r212888496
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://github.com/ar-/incron/archive/0.5.12.tar.gz";
> +    sha256 = "14cgsfyl43pd86wy40m1xwr7ww023n2jyks66ngybz5s4gbhps6c";
> +  };
> +
> +  patchPhase = ''
> +    sed -i "s|PREFIX = /usr/local|PREFIX = $out|g" Makefile
> +    sed -i "s|/bin/bash|${bash}/bin/bash|g" usertable.cpp
> +    sed -i "s|/usr/local/bin:/usr/bin:/bin:/usr/X11R6/bin|/run/current-system/sw/bin|g" usertable.cpp

Yes, this seems weird. Also, here https://github.com/ar-/incron/blob/1eedfbc9b318372efd119fd17f4abdbde561a53d/usertable.cpp#L605

What's the expected behaviour here? Am I reading it right that it clears PATH and then sets it according to line 13? Is that sensible at all compared to actually inheriting PATH?
