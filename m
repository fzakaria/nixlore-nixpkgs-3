From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Mon, 13 Jan 2020 22:43:06 +0000
Message-ID: <76821.rc366068485@nixpkgs.nixlore.dev>
In-Reply-To: <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r366068485
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -0,0 +1,102 @@
> [...]
> +    mkdir -p $out
> +    cp -r ${cfg.configTemplate}/* $out
> +    chmod -R +w $out
> +    ${concatStringsSep "\n" (mapAttrsToList (fileName: filePath: ''
> +      mkdir -p $out/$(dirname ${fileName})
> +      cp ${filePath} $out/${fileName}
> +    '') cfg.configDir)}
> +    chmod -R -w $out

This can be removed, since all of the Nix store is readonly by default anyways.
