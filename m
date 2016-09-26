From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 0.7.20 -> 1.1.0
Date: Mon, 26 Sep 2016 19:33:20 +0000
Message-ID: <18984.rc80554017@nixpkgs.nixlore.dev>
In-Reply-To: <18984.patch.a1f6a1a938d2@nixpkgs.nixlore.dev>
References: <18984@nixpkgs.nixlore.dev> <18984.patch.a1f6a1a938d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18984#discussion_r80554017
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
> @@ -1,19 +1,27 @@
> [...]
> +  buildInputs = [ pythonEnv makeWrapper ];
>  
> -  builder = ./builder.sh;
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R * $out/
> +    mkdir $out/bin
> +    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd

I know this is how it was done in the past but I believe this line isn't required. wrapProgram should handle the path.
