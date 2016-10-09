From: "davorb" <davorb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sun, 09 Oct 2016 09:24:24 +0000
Message-ID: <19362.rc82518484@nixpkgs.nixlore.dev>
In-Reply-To: <19362.rc82506366@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev> <19362.rc82506366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#discussion_r82518484
X-GitHub-Login: davorb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/lib/purple-2
> +    cp pidgin/libpurple/protocols/facebook/.libs/*.so $out/lib/purple-2/
> +  '';
> +
> +  buildInputs = [ pidgin glib json_glib ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/dequis/purple-facebook;

Oh, I forgot to add this in 54e0d1a!
