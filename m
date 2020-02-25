From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Tue, 25 Feb 2020 21:26:58 +0000
Message-ID: <80719.rc384135941@nixpkgs.nixlore.dev>
In-Reply-To: <80719.rc382837035@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.rc382837035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r384135941
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "d36fd87c8937b0ae2b39593aab26f3eb717749d3";
> +    fetchSubmodules = true;
> +    sha256 = "1q7517h10jfvjdk2czq8d6y57r8kr1j1jj2k2ip2qxkpyfigk4rs";
> +   };
> +
> +  postPatch = ''
> +    # deal with clingcon through git submodules recursively importing
> +    # an outdated version of libpotassco which uses deprecated <xlocale.h> header in .cpp files

A slightly more detailed explanation: changing the comment should not (per se) change the output path (which depends on the hash of all the shell snippets).
