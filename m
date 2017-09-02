From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicityBackup module: init at v1.3.0
Date: Sat, 02 Sep 2017 11:18:54 +0000
Message-ID: <28850.rc136694013@nixpkgs.nixlore.dev>
In-Reply-To: <28850.patch.3bc26848bcbf@nixpkgs.nixlore.dev>
References: <28850@nixpkgs.nixlore.dev> <28850.patch.3bc26848bcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28850#discussion_r136694013
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity-backup-sh/default.nix b/pkgs/tools/backup/duplicity-backup-sh/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "duplicity-backup.sh";
> +    rev = "${version}";
> +    sha256 = "0wswm91j2k457p067x07qgdwsjlxm5vqbs8nlg1hy4z02ihqriq6";
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];

Try not to set `phases`, that should typically only be done by more generic builders. In this case you likely want `buildPhase = ":";`.
