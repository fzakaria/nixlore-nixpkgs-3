From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.uniemoji: init at 2016-09-20
Date: Wed, 21 Sep 2016 16:41:03 +0000
Message-ID: <18815.rc79878098@nixpkgs.nixlore.dev>
In-Reply-To: <18815.rc79874615@nixpkgs.nixlore.dev>
References: <18815@nixpkgs.nixlore.dev> <18815.rc79874615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18815#discussion_r79878098
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-uniemoji/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sed -i "s,/etc/xdg/,$out/etc/xdg/," uniemoji.py
> +    sed -i "s,/usr/share/,$out/share/,g" uniemoji.xml.in
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    isIbusEngine = true;
> +    description  = "Input method (ibus) for entering unicode symbols and emoji by name";
> +    homepage     = "https://github.com/salty-horse/ibus-uniemoji";

I usually like to put full address here, so I can click it from the console.
Also I believe I've seen proposal to remove `meta` attr from fetch from github function (could be wrong, though).
