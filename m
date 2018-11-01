From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clustergit: init at 2018-04-18
Date: Thu, 01 Nov 2018 08:44:17 +0000
Message-ID: <49457.rc229972705@nixpkgs.nixlore.dev>
In-Reply-To: <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
References: <49457@nixpkgs.nixlore.dev> <49457.patch.d571f6c42499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49457#discussion_r229972705
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clustergit/default.nix b/pkgs/tools/misc/clustergit/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mnagel";
> +    repo = "clustergit";
> +    rev = "0d94db95f965c0149eb8423eee991c4d18cf2d59";
> +    sha256 = "10v5zq5m1mpzr1xr8y7dkxw654wl9r0hp7n64g4nbjx2ay26yyy4";
> +  };
> +
> +  installPhase = ''

Here (or during some fixup phase) the script should be properly wrapped with a python with all the required packages available using eg. wrapProgram.
