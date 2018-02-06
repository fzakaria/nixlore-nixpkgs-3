From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lsusb for OSX
Date: Tue, 06 Feb 2018 18:38:32 +0000
Message-ID: <34630.rc166401177@nixpkgs.nixlore.dev>
In-Reply-To: <34630.patch.e8f480fb6cc9@nixpkgs.nixlore.dev>
References: <34630@nixpkgs.nixlore.dev> <34630.patch.e8f480fb6cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34630#discussion_r166401177
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/lsusb/default.nix b/pkgs/os-specific/darwin/lsusb/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    install -m 0444 man/lsusb.8 $out/share/man/man8
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/jlhonora/lsusb;
> +    description = "lsusb command for Mac OS X";
> +    platforms = stdenv.lib.platforms.darwin;
> +    license = stdenv.lib.licenses.mit;

Can you add yourself as a maintainer here? Basically you'd just be responsible for version updates and making sure it builds.
