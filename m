From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 25 Sep 2016 11:37:56 +0000
Message-ID: <18868.rc80380111@nixpkgs.nixlore.dev>
In-Reply-To: <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r80380111
X-GitHub-Login: joachifm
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

Please disable problematic phases instead, what you're doing here might be okay for this package but it's bad practice.
