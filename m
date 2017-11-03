From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Fri, 03 Nov 2017 09:24:47 +0000
Message-ID: <31137.rc148735498@nixpkgs.nixlore.dev>
In-Reply-To: <31137.rc148726302@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev> <31137.rc148726302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#discussion_r148735498
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Messaging and emailing app that combines common web applications into one";
> +    homepage = http://rambox.pro;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ gnidorah ];
> +    platforms = platforms.linux;

That'd take some effort: Sencha CMD derivation should be extended to Darwin first. And I'd wager that most macOS users are more comfortable with packaging native to their platform anyway.
