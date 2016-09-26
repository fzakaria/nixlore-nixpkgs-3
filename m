From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 0.7.20 -> 1.1.0
Date: Mon, 26 Sep 2016 20:03:00 +0000
Message-ID: <18984.rc80559851@nixpkgs.nixlore.dev>
In-Reply-To: <18984.rc80554367@nixpkgs.nixlore.dev>
References: <18984@nixpkgs.nixlore.dev> <18984.rc80554367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18984#discussion_r80559851
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
> @@ -1,19 +1,27 @@
> [...]
> -  builder = ./builder.sh;
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R * $out/
> +    mkdir $out/bin
> +    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
> +    chmod +x $out/bin/sabnzbd
> +    wrapProgram $out/bin/sabnzbd --prefix PATH : ${path}

Good point.
