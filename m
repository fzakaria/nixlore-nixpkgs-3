From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passh: init at 2020-03-18
Date: Wed, 18 Mar 2020 19:51:56 +0000
Message-ID: <82289.rc394601166@nixpkgs.nixlore.dev>
In-Reply-To: <82289.patch.68775b63f1f1@nixpkgs.nixlore.dev>
References: <82289@nixpkgs.nixlore.dev> <82289.patch.68775b63f1f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82289#discussion_r394601166
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/passh/default.nix b/pkgs/tools/networking/passh/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir -p $out/bin
> +    cp passh $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/clarkwang/passh";
> +    description = "sshpass alternative for non-interactive ssh auth";
> +    license = licenses.unfree; # Author does not set a license

Please file an issue with them asking them to issue a license? I don't know if we can package it if there is literally no license. Does GitHub's base license grant enough permission to run the code?
