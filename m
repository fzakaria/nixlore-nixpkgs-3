From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add sundials
Date: Sun, 11 Mar 2018 14:39:54 +0000
Message-ID: <36526.rc173656991@nixpkgs.nixlore.dev>
In-Reply-To: <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev> <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526#discussion_r173656991
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  
> +  buildInputs = [ cmake python ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Suite of nonlinear differential/algebraic equation solvers";
> +    homepage    = https://computation.llnl.gov/casc/sundials/main.html;
> +    platforms   = platforms.all;
> +    maintainers = [ idontgetoutmuch ];

You need to add an appropriate attribute in `maintainers/maintainer-list.nix` and refer to that in the `maintainers` field.
