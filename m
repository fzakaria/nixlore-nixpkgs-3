From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Tue, 27 Jun 2017 20:29:29 +0000
Message-ID: <26584.rc124386862@nixpkgs.nixlore.dev>
In-Reply-To: <26584.patch.e33c7fa4c126@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev> <26584.patch.e33c7fa4c126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#discussion_r124386862
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  # Prevent calling out to `git' to generate a version number:
> +  postPatch = ''
> +    substituteInPlace src/Makefile \
> +      --replace '`git describe --always --dirty`' '${version}'
> +  '';
> +
> +  buildPhase = "${bash}/bin/bash ${./helper.sh}";

Is specifically bash needed?
