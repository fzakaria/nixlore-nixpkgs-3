From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passff-host: init at 1.0.2
Date: Wed, 11 Jul 2018 15:09:11 +0000
Message-ID: <43048.rc201727889@nixpkgs.nixlore.dev>
In-Reply-To: <43048.rc200215413@nixpkgs.nixlore.dev>
References: <43048@nixpkgs.nixlore.dev> <43048.rc200215413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43048#discussion_r201727889
X-GitHub-Login: Nadrieril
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

I fixed that
