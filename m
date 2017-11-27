From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentx: init at 2.2.0
Date: Mon, 27 Nov 2017 10:54:57 +0000
Message-ID: <32095.rc153163655@nixpkgs.nixlore.dev>
In-Reply-To: <32095.rc153146693@nixpkgs.nixlore.dev>
References: <32095@nixpkgs.nixlore.dev> <32095.rc153146693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32095#discussion_r153163655
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentx/default.nix b/pkgs/applications/misc/opentx/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [
> +    cmake gcc-arm-embedded
> +    python python.pkgs.pyqt4
> +    qt5.full SDL gmock

Something in the cmakelist was checking for it, so I just added it and the warning went away. Any idea why I get this qt lib file-not-found build error on the newer master branch?
