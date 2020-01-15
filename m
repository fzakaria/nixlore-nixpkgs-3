From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Wed, 15 Jan 2020 09:42:58 +0000
Message-ID: <76821.rc366777617@nixpkgs.nixlore.dev>
In-Reply-To: <76821.rc366068485@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.rc366068485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r366777617
X-GitHub-Login: misuzu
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

Done.
