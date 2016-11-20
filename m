From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogui: init at 1.4.9
Date: Sun, 20 Nov 2016 14:30:18 +0000
Message-ID: <20571.rc88802781@nixpkgs.nixlore.dev>
In-Reply-To: <20571.patch.2e100a3e10e6@nixpkgs.nixlore.dev>
References: <20571@nixpkgs.nixlore.dev> <20571.patch.2e100a3e10e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20571#discussion_r88802781
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gogui/default.nix b/pkgs/games/gogui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mv -vi doc $out/share/doc/gogui
> +    for x in $out/bin/*; do
> +      wrapProgram $x --prefix PATH ":" ${openjdk}/bin
> +    done
> +  '';
> +  meta = {
> +    maintainers = stdenv.lib.maintainers.cleverca22;
> +    description = "Agraphical user interface to programs that play the board game Go and support the Go Text Protocol such as GNU Go.";

Missing space between "A". Also, please remove trailing punctuation.
