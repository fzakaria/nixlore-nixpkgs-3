From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeWrapper: postpone /share linking till final buildEnv
Date: Mon, 09 Jan 2017 23:46:52 +0000
Message-ID: <21771.rc95273526@nixpkgs.nixlore.dev>
In-Reply-To: <21771.rc95267723@nixpkgs.nixlore.dev>
References: <21771@nixpkgs.nixlore.dev> <21771.rc95267723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21771#discussion_r95273526
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
> @@ -61,13 +61,9 @@ stdenv.mkDerivation {
>          fi
>      done
>  
> -    ln -s "$env/share" "$out"

If I understand correctly exactly this would happen:

1. `buildEnv` №1 (that is, `kdeWrapper`) makes `/share` including all packages propagated with `propagatedUserEnvPkgs`;
2. `buildEnv` №2 (`environment.systemPackages`) has №1 as its input (including symlinks to some propagated `foo`) and also `foo` as its second input. Here we get a clash!
