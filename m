From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headphones: init at 0.5.19
Date: Wed, 12 Sep 2018 05:35:22 +0000
Message-ID: <46514.rc216901537@nixpkgs.nixlore.dev>
In-Reply-To: <46514.rc216838603@nixpkgs.nixlore.dev>
References: <46514@nixpkgs.nixlore.dev> <46514.rc216838603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46514#discussion_r216901537
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headphones/default.nix b/pkgs/servers/headphones/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  dontBuild = true;
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ python2 ];
> +
> +  installPhase = ''

Something like this?
```
    installPhase = ''
        mkdir -p $out/bin
        cp -R {data,headphones,lib,Headphones.py} $out/  
        makeWrapper $out/Headphones.py $out/bin/headphones
    ''
```

Do I need the license file?
