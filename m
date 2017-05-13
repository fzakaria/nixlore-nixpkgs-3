From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: init at 0.14.2
Date: Sat, 13 May 2017 15:54:02 +0000
Message-ID: <25760.rc116361146@nixpkgs.nixlore.dev>
In-Reply-To: <25760.patch.a06781877fc7@nixpkgs.nixlore.dev>
References: <25760@nixpkgs.nixlore.dev> <25760.patch.a06781877fc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25760#discussion_r116361146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # stop test runner from switching to BSD utils
> +  preCheck = lib.optional stdenv.isDarwin "sed -i tests/common.sh -e 24,37d";
> +
> +  meta = with stdenv.lib; {
> +    description = "Configurable embedded Linux firmware update creator and runner";
> +    homepage = https://github.com/fhunleth/fwup;
> +    license = licenses.asl20;
> +    platforms = platforms.all;

Do you want to maintain this package?
