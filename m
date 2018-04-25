From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Wed, 25 Apr 2018 23:28:57 +0000
Message-ID: <39512.rc184234703@nixpkgs.nixlore.dev>
In-Reply-To: <39512@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#discussion_r184234703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libav/default.nix b/pkgs/development/libraries/libav/default.nix
> @@ -41,7 +41,10 @@ let
>        inherit sha1; # upstream directly provides sha1 of releases over https
>      };
>  
> -    patches = []
> +    patches = [
> +      # From Handbrake
> +      ./A21-mp4-sdtp.patch

Could you add a link to where the patch comes from, or even better use `fetchurl` to obtain it. Additionally, could you link to a libav issue tracking the merge of the patch into upstream libav?
