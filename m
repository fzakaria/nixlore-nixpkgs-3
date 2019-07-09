From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-you-should-use: init at 1.1.0
Date: Tue, 09 Jul 2019 21:28:45 +0000
Message-ID: <63920.rc301802361@nixpkgs.nixlore.dev>
In-Reply-To: <63920.rc298811492@nixpkgs.nixlore.dev>
References: <63920@nixpkgs.nixlore.dev> <63920.rc298811492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63920#discussion_r301802361
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-you-should-use/default.nix b/pkgs/shells/zsh/zsh-you-should-use/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -D you-should-use.plugin.zsh $out/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/MichaelAquilina/zsh-you-should-use;

Yeah, I'd stick to the current convention for now. Regardless of what comes out in the end, this kind of change can be automated.
