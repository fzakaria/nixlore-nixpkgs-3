From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Sun, 20 Oct 2019 20:06:48 +0000
Message-ID: <71259.rc336794756@nixpkgs.nixlore.dev>
In-Reply-To: <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r336794756
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  src = fetchzip {
> +    url = "http://releases.obins.net/occ/linux/tar/ObinsKit_${version}_x64.tar.gz";
> +    sha256 = "0wxsrpv2s917zhx8q5r3p136mj1sbm0adby2vqvi2n6af4bqb9aa";
> +  };
> +
> +  buildInputs = [
> +    makeWrapper
> +  ];

should be nativeBuildInputs, also you may want to add patchelf
