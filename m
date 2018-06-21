From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 12:42:23 +0000
Message-ID: <42324.rc197117597@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#discussion_r197117597
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -61,8 +61,8 @@ in {
>        description = "PCSC-Lite daemon";
>        environment.PCSCLITE_HP_DROPDIR = pluginEnv;
>        serviceConfig = {
> -        ExecStart = "${pkgs.pcsclite}/sbin/pcscd -f -x -c ${cfgFile}";
> -        ExecReload = "${pkgs.pcsclite}/sbin/pcscd -H";
> +        ExecStart = "${stdenv.lib.getBin pkgs.pcsclite}/sbin/pcscd -f -x -c ${cfgFile}";
> +        ExecReload = "${stdenv.lib.getBin pkgs.pcsclite}/sbin/pcscd -H";

Here and elsewhere `lib` is already available. Could you use `lib` instead of `stdenv.lib`?
