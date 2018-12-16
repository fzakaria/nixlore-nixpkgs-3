From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: enable on darwin
Date: Sun, 16 Dec 2018 11:31:48 +0000
Message-ID: <52349.rc241976941@nixpkgs.nixlore.dev>
In-Reply-To: <52349.patch.7a97f697d53f@nixpkgs.nixlore.dev>
References: <52349@nixpkgs.nixlore.dev> <52349.patch.7a97f697d53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52349#discussion_r241976941
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dashing/default.nix b/pkgs/tools/misc/dashing/default.nix
> @@ -21,6 +21,6 @@ buildGoPackage rec {
>      homepage    = https://github.com/technosophos/dashing;
>      license     = licenses.mit;
>      maintainers = [ ];
> -    platforms   = platforms.linux;
> +    platforms   = platforms.linux ++ platforms.darwin;

Is there any reason for this not to be `platforms.all`?
