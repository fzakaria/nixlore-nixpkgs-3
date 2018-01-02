From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Tue, 02 Jan 2018 09:09:13 +0000
Message-ID: <32712.rc159190821@nixpkgs.nixlore.dev>
In-Reply-To: <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev> <32712.patch.9e27701d64e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#discussion_r159190821
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1max6rgangmw892l8zpijhx5bj9zllqim457k1dq7vf1mzybihr6";
> +    leaveDotGit = true;
> +  };
> +
> +  buildInputs = [ git libtool ];
> +
> +  goPackagePath = "github.com/docker/notary";

The move to `theupdateframework` (due to giving the project to CNCF) happened after the `v0.4.3` release.. so building imports, etc.. are still refering the path with `docker`.
