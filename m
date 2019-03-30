From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] behdad-fonts: init at v0.0.3
Date: Sat, 30 Mar 2019 02:13:06 +0000
Message-ID: <58497.rc270609406@nixpkgs.nixlore.dev>
In-Reply-To: <58497.patch.e1a6b53e2964@nixpkgs.nixlore.dev>
References: <58497@nixpkgs.nixlore.dev> <58497.patch.e1a6b53e2964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58497#discussion_r270609406
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/behdad-fonts/default.nix b/pkgs/data/fonts/behdad-fonts/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/behdad-fonts
> +    cp -v $( find . -name '*.ttf') $out/share/fonts/behdad-fonts
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/font-store/BehdadFont;
> +    description = "A Persian/Arabic Open Source Font - بهداد: فونت فارسی با مجوز آزاد";

I think we should stick with ASCII here.
