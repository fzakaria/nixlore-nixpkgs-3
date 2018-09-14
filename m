From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 20:35:35 +0000
Message-ID: <46667.rc217835178@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r217835178
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix b/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +       "-DBUILD_HPMC="${onOffBool components.hpmc}"
> +       "-DBUILD_MD="${onOffBool components.md}"
> +       "-DBUILD_METAL="${onOffBool components.metal}"
> +       "-DBUILD_TESTING="${onOffBool components.testing}"
> +    )
> +  '';
> +
> +  checkTarget = "test";

That only has an effect if you set `doCheck=true;`
