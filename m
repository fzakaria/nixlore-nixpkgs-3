From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woof: init at 2012-05-31
Date: Sun, 14 Jan 2018 17:06:19 +0000
Message-ID: <33861.rc161403811@nixpkgs.nixlore.dev>
In-Reply-To: <33861.patch.37972482d024@nixpkgs.nixlore.dev>
References: <33861@nixpkgs.nixlore.dev> <33861.patch.37972482d024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33861#discussion_r161403811
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woof/default.nix b/pkgs/tools/misc/woof/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    '';
> +
> +  meta = {
> +    homepage = http://www.home.unix-ag.org/simon/woof.html;
> +    description = "Web Offer One File - Command-line utility to easily exchange files over a local network";
> +    license = stdenv.lib.licenses.gpl2Plus;
> +    platforms = stdenv.lib.platforms.unix;
> +  };

To add yourself as a maintainer, use
```
maintainers = with stdenv.lib.maintainers; [ lschuermann ];
```
And don't forget to add yourself to https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix
