From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: minor cleanup changes
Date: Sun, 15 Oct 2017 06:36:24 +0000
Message-ID: <30401.rc144710939@nixpkgs.nixlore.dev>
In-Reply-To: <30401.rc144690130@nixpkgs.nixlore.dev>
References: <30401@nixpkgs.nixlore.dev> <30401.rc144690130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30401#discussion_r144710939
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -47,9 +51,9 @@ stdenv.mkDerivation rec {
>    # like pgpring, pgpewrap, ...
>    NIX_LDFLAGS = "-lidn";
>  
> -  configureScript = "./prepare";
> -
> -  enableParallelBuilding = true;
> +  postInstall = ''
> +    ln -s $out/bin/neomutt $out/bin/mutt

I've added a wrapper.
