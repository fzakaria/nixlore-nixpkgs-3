From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: init at a10
Date: Fri, 02 Feb 2018 00:44:42 +0000
Message-ID: <34386.rc165531853@nixpkgs.nixlore.dev>
In-Reply-To: <34386.rc165530005@nixpkgs.nixlore.dev>
References: <34386@nixpkgs.nixlore.dev> <34386.rc165530005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34386#discussion_r165531853
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "LookingGlass";
> +    rev = version;
> +    sha256 = "10jxnkrvskjzkg86iz3hnb5v91ykzx6pvcnpy1v4436g5f2d62wn";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [ SDL SDL2 SDL2_ttf openssl spice_protocol fontconfig

Hmm, you are right, those are needed by `SDL2`. We should probably propagate them from there.
