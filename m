From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadical: init at 1.2.1
Date: Fri, 27 Mar 2020 23:11:15 +0000
Message-ID: <83224.rc399577693@nixpkgs.nixlore.dev>
In-Reply-To: <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
References: <83224@nixpkgs.nixlore.dev> <83224.patch.c5a12e33d29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83224#discussion_r399577693
X-GitHub-Login: puzzlewolf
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

https://nixos.org/nixpkgs/manual/#reviewing-contributions-new-packages asks for `meta.platforms` to be set.
