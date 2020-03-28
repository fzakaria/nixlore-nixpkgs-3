From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Sat, 28 Mar 2020 11:04:21 +0000
Message-ID: <83224.rc399649421@nixpkgs.nixlore.dev>
In-Reply-To: <83224.rc399577693@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.rc399577693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r399649421
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/cadical/default.nix b/pkgs/applications/science/logic/cadical/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p "$out/share/doc/${pname}-${version}/"
> +    install -Dm0755 {LICEN?E,README*,VERSION} "$out/share/doc/${pname}-${version}/"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simplified Satisfiability Solver";
> +    maintainers = with maintainers; [ shnarazk ];
> +    # platforms = platforms.unix;

I fixed it at 4c92799fd103a .
