From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliquer: init at 1.21
Date: Sat, 14 Apr 2018 08:26:19 +0000
Message-ID: <38795.rc181545833@nixpkgs.nixlore.dev>
In-Reply-To: <38795.patch.2c23faa3d81f@nixpkgs.nixlore.dev>
References: <38795@nixpkgs.nixlore.dev> <38795.patch.2c23faa3d81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38795#discussion_r181545833
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cliquer/default.nix b/pkgs/development/libraries/science/math/cliquer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    description = "Routines for clique searching";
> +    longDescription = ''
> +      Cliquer is a set of C routines for finding cliques in an arbitrary weighted graph.
> +      It uses an exact branch-and-bound algorithm developed by Patric Östergård.
> +      It is designed with the aim of being efficient while still being flexible and
> +      easy to use.
> +    '';
> +    license = with licenses; [ gpl2 ];

Please get rid of the list and just use `licenses.gpl2Plus`:

> Cliquer is licensed under the GNU General Public License as published
by the Free Software Foundation; either version 2 of the License, or
(at your option) any later version.

(from the README in the tarball)
