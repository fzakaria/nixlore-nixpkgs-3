From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libratbag: init at v0.9.903
Date: Mon, 10 Sep 2018 06:08:10 +0000
Message-ID: <46274.rc216206587@nixpkgs.nixlore.dev>
In-Reply-To: <46274.rc216141764@nixpkgs.nixlore.dev>
References: <46274@nixpkgs.nixlore.dev> <46274.rc216141764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46274#discussion_r216206587
X-GitHub-Login: mvnetbiz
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

If this is moved to `buildInputs`, the patch shebangs for "ratbagctl" gives the wrong python, and program fails because it can't import the right modules. This seemed like the wrong place to put it based on nixos manual's description of the different build inputs, but I am not sure how to get around that.
