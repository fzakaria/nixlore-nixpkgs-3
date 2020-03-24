From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 10:59:53 +0000
Message-ID: <83234.rc397066153@nixpkgs.nixlore.dev>
In-Reply-To: <83234.rc397041317@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.rc397041317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397066153
X-GitHub-Login: kwohlfahrt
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

No particular reason, I had two separate loops in some previous revisions so this is left over from that. That does remind me I wanted to add the ModelSim binary as well!
