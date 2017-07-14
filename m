From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce virtualisation.libvirtd.qemuOvmf.
Date: Fri, 14 Jul 2017 15:35:29 +0000
Message-ID: <25397.rc127484809@nixpkgs.nixlore.dev>
In-Reply-To: <25397.rc115140489@nixpkgs.nixlore.dev>
References: <25397@nixpkgs.nixlore.dev> <25397.rc115140489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25397#discussion_r127484809
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -14,6 +14,9 @@ let
>      ${cfg.extraConfig}
>    '';
>    qemuConfigFile = pkgs.writeText "qemu.conf" ''
> +    ${optionalString cfg.qemuOvmf ''
> +      nvram = ["${pkgs.OVMF}/FV/OVMF_CODE.fd:${pkgs.OVMF}/FV/OVMF_VARS.fd"]

PR: https://github.com/NixOS/nixpkgs/pull/27387
