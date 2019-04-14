From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Sun, 14 Apr 2019 14:47:46 +0000
Message-ID: <58173.rc275160358@nixpkgs.nixlore.dev>
In-Reply-To: <58173.rc275154533@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev> <58173.rc275154533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#discussion_r275160358
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/brillo/default.nix b/pkgs/os-specific/linux/brillo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0sadsqjxwvmq2jrvq8skvix3jg936k1qsv1x2hw8v9w6craghm99";
> +  };
> +  makeFlags = [ "PREFIX=$(out)" "AADIR=$(out)/etc/apparmor.d"];
> +  nativeBuildInputs = [ go-md2man which ];
> +  buildFlags = [ "dist" ];
> +  installTargets = "install-dist";
> +  patches = [
> +  (substituteAll {

I'm happy to go through and fix this in a little bit, is there a style guide/example of a package that does it well?
