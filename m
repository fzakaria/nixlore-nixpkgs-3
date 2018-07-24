From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Tue, 24 Jul 2018 21:58:36 +0000
Message-ID: <44029.rc204925186@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r204925186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      ln -s $pgm $out/bin;
> +    done
> +
> +    for pgm in $out/opl/oplide/jre/bin/*;
> +    do
> +      if grep ELF $pgm > /dev/null;
> +      then
> +        patchelf --set-interpreter "$interpreter" $pgm;

I'm pretty sure patchelf already checks whether it's an ELF binary or not. You could also then merge the patchelf loops.
