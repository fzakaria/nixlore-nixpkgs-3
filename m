From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Mon, 10 Sep 2018 07:24:18 +0000
Message-ID: <46274.rc216219982@nixpkgs.nixlore.dev>
In-Reply-To: <46274.rc216141764@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.rc216141764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r216219982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner  = "libratbag";
> +    repo   = "libratbag";
> +    rev    = "v${version}";
> +    sha256 = "0cr5skrb7a5mgj7dkm647ib8336hb88bf11blaf6xldafi8b0jlj";
> +  };
> +
> +  nativeBuildInputs = [
> +    (python3.withPackages (ps: with ps; [ evdev pygobject3 ]))

The issue is probably that `meson` propagates its own `python`, it is going to be fixed in #46020. For now, could you add a TODO comment saying that Python should go to `buildInputs` once https://github.com/NixOS/nixpkgs/pull/46020 is merged?
