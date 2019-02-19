From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Tue, 19 Feb 2019 21:26:23 +0000
Message-ID: <55422.rc258236449@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258236449
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      fetchSubmodules = true;
> +    };
> +
> +  # NOTE: dbus is broken
> +  cmakeFlags = [
> +    "-DHUNTER_ENABLED=OFF"
> +    "-DETHASHCUDA=ON"
> +    "-DCMAKE_INSTALL_PREFIX=./install"

I think that if you remove this line, the installPhase will become unnecessary.
