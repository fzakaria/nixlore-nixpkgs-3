From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sat, 01 Oct 2016 10:17:33 +0000
Message-ID: <18868.rc81447760@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc80380111@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc80380111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r81447760
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +      description = "a well known password manager";
> +      homepage = https://www.enpass.io/;
> +      license = stdenv.lib.licenses.unfree;
> +      platforms = stdenv.lib.platforms.linux;
> +    };
> +
> +    buildInputs = [makeWrapper dpkg patchelf ];
> +    phases = [ "unpackPhase" "installPhase" ];

Are you sure this is considered bad practice when packaging binaries? I find it acceptable here (but I might be mistaken)
