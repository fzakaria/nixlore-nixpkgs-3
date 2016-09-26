From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 0.7.20 -> 1.1.0
Date: Mon, 26 Sep 2016 19:35:50 +0000
Message-ID: <18984.rc80554510@nixpkgs.nixlore.dev>
In-Reply-To: <18984.patch.a1f6a1a938d2@nixpkgs.nixlore.dev>
References: <18984@nixpkgs.nixlore.dev> <18984.patch.a1f6a1a938d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18984#discussion_r80554510
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
> @@ -1,19 +1,27 @@
> [...]
> +    mkdir $out/bin
> +    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
> +    chmod +x $out/bin/sabnzbd
> +    wrapProgram $out/bin/sabnzbd --prefix PATH : ${path}
> +  '';
>  
>    meta = with stdenv.lib; {
>      description = "Usenet NZB downloader, par2 repairer and auto extracting server";

Would you like to become a maintainer? It would be awesome if you could adopt this package.
