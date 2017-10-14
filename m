From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: minor cleanup changes
Date: Sat, 14 Oct 2017 11:56:35 +0000
Message-ID: <30401.rc144692761@nixpkgs.nixlore.dev>
In-Reply-To: <30401.rc144690130@nixpkgs.nixlore.dev>
References: <30401@nixpkgs.nixlore.dev> <30401.rc144690130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30401#discussion_r144692761
X-GitHub-Login: flokli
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

Renaming mutt to neomutt was done intentionally, [voted for](http://mailman.neomutt.org/pipermail/neomutt-devel-neomutt.org/2017-September/000535.html) and and [announced](http://mailman.neomutt.org/pipermail/neomutt-devel-neomutt.org/2017-September/000526.html) on ML and changelogs. It's really not mutt anymore, and wants to stand apart from Mutt.
