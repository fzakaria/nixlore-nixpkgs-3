From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 3proxy: init at 0.8.13
Date: Mon, 26 Aug 2019 14:49:28 +0000
Message-ID: <67507.rc317640435@nixpkgs.nixlore.dev>
In-Reply-To: <67507.patch.b571728081aa@nixpkgs.nixlore.dev>
References: <67507@nixpkgs.nixlore.dev> <67507.patch.b571728081aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67507#discussion_r317640435
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/3proxy/default.nix b/pkgs/applications/networking/3proxy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  preConfigure = ''
> +    ln -s Makefile.Linux Makefile
> +    substituteInPlace Makefile \
> +      --replace /usr/local /usr \
> +      --replace '$(DESTDIR)$(prefix)' '$(DESTDIR)'
> +  '';
> +
> +  meta = {

`meta = with stdenv.lib {` would work better
