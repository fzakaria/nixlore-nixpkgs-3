From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcgi: init -> 0.10.5
Date: Sun, 20 May 2018 20:38:12 +0000
Message-ID: <40169.rc189469910@nixpkgs.nixlore.dev>
In-Reply-To: <40169.rc187777447@nixpkgs.nixlore.dev>
References: <40169@nixpkgs.nixlore.dev> <40169.rc187777447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40169#discussion_r189469910
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kcgi/default.nix b/pkgs/development/web/kcgi/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  patchPhase = ''substituteInPlace configure \
> +    --replace /usr/local /
> +  '';
> +  
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ ] ++ stdenv.lib.optionals stdenv.isLinux [ libbsd ] ;
> +
> +  configurePhase = "./configure";

I was unaware of that. Fixed.
