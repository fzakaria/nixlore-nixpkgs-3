From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: init at 0.3.0
Date: Sat, 22 Sep 2018 23:03:02 +0000
Message-ID: <47195.rc219684096@nixpkgs.nixlore.dev>
In-Reply-To: <47195.rc219683892@nixpkgs.nixlore.dev>
References: <47195@nixpkgs.nixlore.dev> <47195.rc219683892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47195#discussion_r219684096
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/desync/default.nix b/pkgs/applications/networking/sync/desync/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  goDeps = ./deps.nix;
> +
> +  meta = with stdenv.lib; {
> +    description = "Content-addressed binary distribution system";
> +    longDescription = "An alternate implementation of the casync protocol and storage mechanism with a focus on production-readiness";
> +    homepage = https://github.com/folbricht/desync;
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.chaduffy ];

By convention, `meta.platforms` should be specified  (although omitting it doesn't cause an error). 
It can be set to `platforms.all` to mean no restriction.
