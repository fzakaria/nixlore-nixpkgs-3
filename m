From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogui: init at 1.4.9
Date: Mon, 21 Nov 2016 04:48:35 +0000
Message-ID: <20571.rc88829180@nixpkgs.nixlore.dev>
In-Reply-To: <20571.rc88802799@nixpkgs.nixlore.dev>
References: <20571@nixpkgs.nixlore.dev> <20571.rc88802799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20571#discussion_r88829180
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gogui/default.nix b/pkgs/games/gogui/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mkdir -p $out/share/doc
> +    mv -vi {bin,lib} $out/
> +    mv -vi doc $out/share/doc/gogui
> +    for x in $out/bin/*; do
> +      wrapProgram $x --prefix PATH ":" ${openjdk}/bin
> +    done
> +  '';
> +  meta = {

done
