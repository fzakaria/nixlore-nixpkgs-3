From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Mon, 29 Jul 2019 22:31:29 +0000
Message-ID: <22357.rc308464762@nixpkgs.nixlore.dev>
In-Reply-To: <22357.patch.32bef6d9889c@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev> <22357.patch.32bef6d9889c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#discussion_r308464762
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -687,6 +687,8 @@ let
>      propagatedBuildInputs = [ pkgs.openssl IPCRun3 ];
>      patchPhase = ''
>        sed -i 's|my $openssl_bin = "openssl";|my $openssl_bin = "${pkgs.openssl}/bin/openssl";|' lib/Authen/ModAuthPubTkt.pm
> +      # -dss1 doesn't exist for dgst in openssl 1.1, -sha1 can also handle DSA keys now
> +      sed -i 's|-dss1|-sha1|' lib/Authen/ModAuthPubTkt.pm

I'd recommend `substituteInPlace`. That warns when upstream changes the code and the pattern no longer matches.
