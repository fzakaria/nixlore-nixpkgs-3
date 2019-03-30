From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir-standard-fonts: init at d36727d
Date: Sat, 30 Mar 2019 23:35:22 +0000
Message-ID: <57943.rc270645086@nixpkgs.nixlore.dev>
In-Reply-To: <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
References: <57943@nixpkgs.nixlore.dev> <57943.patch.ae3baceac275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57943#discussion_r270645086
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ir-standard-fonts/default.nix b/pkgs/data/fonts/ir-standard-fonts/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/ir-standard-fonts
> +    cp -v $( find . -name '*.ttf') $out/share/fonts/ir-standard-fonts
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/morealaz/ir-standard-fonts;
> +    description = "Iran Supreme Council of Information and Communication Technology (SCICT) standard Persian fonts series.";

The [package description](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) should not end in a period:
```suggestion
    description = "Iran Supreme Council of Information and Communication Technology (SCICT) standard Persian fonts series";
```
