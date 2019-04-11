From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Thu, 11 Apr 2019 04:37:06 +0000
Message-ID: <59292.rc274254966@nixpkgs.nixlore.dev>
In-Reply-To: <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274254966
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev    = "refs/tags/v${version}";
> +    sha256 = "09xy5pmiwq0lxf2m8p4q5r892mfmn32vf8m75p84jnz4707z1l0j";
> +  };
> +
> +  configurePhase = ''
> +    mkdir -p build
> +    cd build
> +    cmake -L ../

You shouldn't need to define a configure phase. cmake has one builtin that works, and adds some useful flags.
