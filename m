From: "furdiburd" <furdiburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BD+ decoding library does not work
Date: Fri, 26 Sep 2025 17:26:26 +0000
Message-ID: <75646.c3339750615@nixpkgs.nixlore.dev>
In-Reply-To: <75646@nixpkgs.nixlore.dev>
References: <75646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75646#issuecomment-3339750615
X-GitHub-Login: furdiburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue today, in short all you need to do to get vlc working with blurays is adding this code to your config from asininemonkey 

> { config, pkgs, ... }:
> 
> let
>   libbluray = pkgs.libbluray.override {
>     withAACS = true;
>     withBDplus = true;
>     withJava = true;
>   };
> 
>   vlc = pkgs.vlc.override { inherit libbluray; };
> in
> 
> { environment.systemPackages = [ vlc ] }` 

then download the keydb.cfg from somewhere (you can find sources for it easily with a search engine) then create the folder aacs  in config then copy the keydb.cfg  there (~/.config/aacs/) and rename it to KEYDB.cfg
