From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Sun, 02 Feb 2020 16:42:45 +0000
Message-ID: <78775.rc373859152@nixpkgs.nixlore.dev>
In-Reply-To: <78775.rc373807182@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.rc373807182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r373859152
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -36,14 +36,23 @@
> [...]
> +    sha256 = "169ikv2sssfbqml7bs146dj035xifxm9b12r4rzmgpvswfhca90l";
>    };
>  
> +  # This patch fixes crash when set -u is enabled
> +  patches = [
> +    (fetchpatch {
> +      name = "bash-variable-fix.patch";
> +      url = "https://bugzilla-geant4.kek.jp/attachment.cgi?id=603&action=diff&collapsed=&headers=1&format=raw";

oof.
