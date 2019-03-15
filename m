From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 02:39:12 +0000
Message-ID: <57519.rc265832924@nixpkgs.nixlore.dev>
In-Reply-To: <57519.rc265815412@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.rc265815412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265832924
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

If the default for them is `true`, then `mode = "chroot-only"` will still have these options all set to `true` and not `false`.
