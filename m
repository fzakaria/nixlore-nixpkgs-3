From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sat, 08 Oct 2016 17:19:43 +0000
Message-ID: <19362.rc82506366@nixpkgs.nixlore.dev>
In-Reply-To: <19362.patch.7cf6f46bd13c@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev> <19362.patch.7cf6f46bd13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#discussion_r82506366
X-GitHub-Login: primeos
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

If you use `fetchFromGitHub` you could use `inherit (src.meta) homepage;` here :wink:
