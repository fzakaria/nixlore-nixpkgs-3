From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buck: init at v2017.05.31.01
Date: Thu, 08 Jun 2017 06:52:29 +0000
Message-ID: <26438.rc120811183@nixpkgs.nixlore.dev>
In-Reply-To: <26438.rc120807993@nixpkgs.nixlore.dev>
References: <26438@nixpkgs.nixlore.dev> <26438.rc120807993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26438#discussion_r120811183
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "1g3yg8qq91cdhsq7zmir7wxw3767l120f5zhq969gppdw9apqy0s";
> +  };
> +
> +  patches = [ ./pex-mtime.patch ];
> +
> +  postPatch = ''
> +    for f in $(grep -l -r '/bin/bash'); do
> +      substituteInPlace "$f" --replace '/bin/bash' '${bash}/bin/bash'

it is not only used as shebang.
