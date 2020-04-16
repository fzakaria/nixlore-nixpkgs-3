From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Thu, 16 Apr 2020 04:11:56 +0000
Message-ID: <85334.rc409270225@nixpkgs.nixlore.dev>
In-Reply-To: <85334.rc409270030@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.rc409270030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r409270225
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -220,6 +218,10 @@ in stdenv.mkDerivation {
>  
>    doCheck = false; # fails a bunch of tests
>  
> +  preInstall = ''
> +    export DESTDIR=/

Afaik it should be already the default `DESTDIR`.
