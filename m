From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nahid-fonts:init at v0.3.0
Date: Sun, 31 Mar 2019 17:07:59 +0000
Message-ID: <58488.rc270675190@nixpkgs.nixlore.dev>
In-Reply-To: <58488.patch.fd67395f4de0@nixpkgs.nixlore.dev>
References: <58488@nixpkgs.nixlore.dev> <58488.patch.fd67395f4de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58488#discussion_r270675190
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nahid-fonts/default.nix b/pkgs/data/fonts/nahid-fonts/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir -p $out/share/fonts/nahid-fonts
> +    cp -v $( find . -name '*.ttf') $out/share/fonts/nahid-fonts
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/rastikerdar/nahid-font;
> +    description = "A Persian (Farsi) Font - قلم (فونت) فارسی ناهید";
> +    license = licenses.ofl;

Seems to be a different license: https://github.com/rastikerdar/nahid-font/blob/master/LICENSE
IANAL, but this looks like a `licenses.free` license to me.
