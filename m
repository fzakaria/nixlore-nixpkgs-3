From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 00:32:59 +0000
Message-ID: <57519.rc265815412@nixpkgs.nixlore.dev>
In-Reply-To: <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265815412
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -0,0 +1,192 @@
> [...]
> +      in lib.mkIf config.confinement.enable {
> +        serviceConfig = {
> +          RootDirectory = pkgs.runCommand rootName {} "mkdir \"$out\"";
> +          TemporaryFileSystem = "/";
> +          MountFlags = lib.mkDefault "private";
> +        } // lib.optionalAttrs (config.confinement.mode == "full-apivfs") {
> +          MountAPIVFS = true;
> +          PrivateDevices = true;

Considering that at some point https://github.com/NixOS/nixpkgs/issues/14645 might progress (I intend to give it a shot), it could be a good idea to not rely on these options all being `false` by default.
