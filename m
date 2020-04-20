From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: Simplify unit script names
Date: Mon, 20 Apr 2020 13:33:48 +0000
Message-ID: <85428.rc411380477@nixpkgs.nixlore.dev>
In-Reply-To: <85428.rc411231474@nixpkgs.nixlore.dev>
References: <85428@nixpkgs.nixlore.dev> <85428.rc411231474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85428#discussion_r411380477
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -201,8 +201,23 @@ let
> [...]
> +        executable = true;
> +        destination = "/bin/${scriptName}";
> +        text = ''
> +          #!${pkgs.runtimeShell} -e
> +          ${text}
> +        '';
> +        checkPhase = ''
> +          ${pkgs.stdenv.shell} -n "$out/bin/${scriptName}"

Yes, I copied it from there.
