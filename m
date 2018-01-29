From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: init at a10
Date: Mon, 29 Jan 2018 16:39:19 +0000
Message-ID: <34386.rc164488070@nixpkgs.nixlore.dev>
In-Reply-To: <34386.patch.93532b0d3a1a@nixpkgs.nixlore.dev>
References: <34386@nixpkgs.nixlore.dev> <34386.patch.93532b0d3a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34386#discussion_r164488070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gnif";
> +    repo = "LookingGlass";
> +    rev = "a10";
> +    sha256 = "10jxnkrvskjzkg86iz3hnb5v91ykzx6pvcnpy1v4436g5f2d62wn";
> +  };
> +
> +  buildInputs = [ pkgconfig SDL SDL2 SDL2_ttf openssl spice_protocol fontconfig

`pkgconfig` should go to `nativeBuildInputs`.
