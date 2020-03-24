From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 10:17:35 +0000
Message-ID: <83234.rc397041317@nixpkgs.nixlore.dev>
In-Reply-To: <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397041317
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -110,10 +138,40 @@ in buildFHSUserEnv {
> [...]
> +    quartusExecutables = (map (c: "quartus/bin/quartus_${c}") [
> +      "asm" "cdb" "cpf" "drc" "eda" "fit" "jbcc" "jli" "map" "pgm" "pow"
> +      "sh" "si" "sim" "sta" "stp" "tan"
> +    ]) ++ [ "quartus/bin/quartus" ];
> +
> +    qsysExecutables = (map (c: "quartus/sopc_builder/bin/qsys-${c}") [
> +      "generate" "edit" "script"
> +    ]);

Just out of curiosity, why not merge this list to `quartusExecutables`? It will ease on you in the shell script following this line.
