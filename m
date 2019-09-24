From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tks: init at 1.0.32
Date: Tue, 24 Sep 2019 12:13:29 +0000
Message-ID: <69341.rc327578304@nixpkgs.nixlore.dev>
In-Reply-To: <69341.patch.b707da142553@nixpkgs.nixlore.dev>
References: <69341@nixpkgs.nixlore.dev> <69341.patch.b707da142553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69341#discussion_r327578304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tks/default.nix b/pkgs/applications/office/tks/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    sed -i "s|.\+bin/perl|#!${perlEnv}/bin/perl -I $out/${perl.libPrefix}|" $out/bin/*
> +    sed -i "s|/usr/bin|$out/bin|g" $out/bin/*
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Timekeeping sucks, TKS makes it suck less";

Is there a homepage for this project?
