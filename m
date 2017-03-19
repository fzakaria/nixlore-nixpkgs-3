From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bevelbar: init at 16.11
Date: Sun, 19 Mar 2017 19:23:53 +0000
Message-ID: <24072.rc106815789@nixpkgs.nixlore.dev>
In-Reply-To: <24072.rc106815692@nixpkgs.nixlore.dev>
References: <24072@nixpkgs.nixlore.dev> <24072.rc106815692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24072#discussion_r106815789
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/bevelbar/default.nix b/pkgs/applications/window-managers/bevelbar/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ libX11 libXrandr libXft ];
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +  installFlags = [ "prefix=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An X11 status bar with fancy schmancy 1985-ish beveled borders";
> +    homepage = "https://github.com/${repoOwner}/${repo}";

@neeasade Reason I asked this is because, it just seems weird to me, but wanted clarification; I looked at tint2 and it is in applications/misc; @Mic92 will know :)
