From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Thu, 28 Jun 2018 19:30:40 +0000
Message-ID: <42574.rc198959273@nixpkgs.nixlore.dev>
In-Reply-To: <42574.patch.4d1818342147@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev> <42574.patch.4d1818342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#discussion_r198959273
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      $out/Write/Write
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://www.styluslabs.com/;
> +    description = "Write is a word processor for handwriting.";
> +    platforms = platforms.linux;
> +    maintainers = [ oyren ];

`stdenv.lib.maintainers.oyren`, see the OfBorg error:
```
while evaluating the attribute 'maintainers' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/applications/graphics/write_stylus/default.nix:52:5:
undefined variable 'oyren' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/applications/graphics/write_stylus/default.nix:52:21
```
