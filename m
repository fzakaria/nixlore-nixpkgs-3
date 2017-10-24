From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk : init at 2.0.3
Date: Tue, 24 Oct 2017 08:26:21 +0000
Message-ID: <30750.rc146485890@nixpkgs.nixlore.dev>
In-Reply-To: <30750.rc146481383@nixpkgs.nixlore.dev>
References: <30750@nixpkgs.nixlore.dev> <30750.rc146481383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30750#discussion_r146485890
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/default.nix b/pkgs/development/compilers/dotnet/sdk/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      mkdir -p $out/bin
> +      cp -r ./ $out
> +      ln -s $out/dotnet $out/bin/dotnet
> +      runHook postInstall
> +    '';
> +
> +    meta = with stdenv.lib; {
> +      homepage = http://dotnet.github.io/core/;

Fixed, thanks
