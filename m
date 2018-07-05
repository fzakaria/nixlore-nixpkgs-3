From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: init at 1.0.2
Date: Thu, 05 Jul 2018 01:18:34 +0000
Message-ID: <43048.rc200215413@nixpkgs.nixlore.dev>
In-Reply-To: <43048.patch.ceb9110aad94@nixpkgs.nixlore.dev>
References: <43048@nixpkgs.nixlore.dev> <43048.patch.ceb9110aad94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43048#discussion_r200215413
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/passff-host/default.nix b/pkgs/tools/security/passff-host/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  preBuild = "cd src";
> +  postBuild = "cd ..";
> +
> +  installPhase = ''
> +    install -D bin/testing/passff.py $out/passff.py
> +    cp bin/testing/passff.json $out/passff.json

I think this shouldn't go to $out/ directly, but maybe `$out/share/passff-host/passff.json`?
