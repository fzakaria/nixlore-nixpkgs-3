From: "igorrafael" <igorrafael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce virtualisation.libvirtd.qemuOvmf.
Date: Sun, 07 May 2017 14:09:19 +0000
Message-ID: <25397.c299708700@nixpkgs.nixlore.dev>
In-Reply-To: <25397@nixpkgs.nixlore.dev>
References: <25397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25397#issuecomment-299708700
X-GitHub-Login: igorrafael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They do

On Sun, May 7, 2017, 07:31 Peter Hoeg <notifications@github.com> wrote:

> *@peterhoeg* commented on this pull request.
> ------------------------------
>
> In nixos/modules/virtualisation/libvirtd.nix
> <https://github.com/NixOS/nixpkgs/pull/25397#discussion_r115140489>:
>
> > @@ -14,6 +14,9 @@ let
>      ${cfg.extraConfig}
>    '';
>    qemuConfigFile = pkgs.writeText "qemu.conf" ''
> +    ${optionalString cfg.qemuOvmf ''
> +      nvram = ["${pkgs.OVMF}/FV/OVMF_CODE.fd:${pkgs.OVMF}/FV/OVMF_VARS.fd"]
>
> Doesn't the OVMF_VARS.fd file need to be read/write?
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25397#pullrequestreview-36662506>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABNaSbt0a02vpWODdheYcuNo4Kx4z3RDks5r3aukgaJpZM4NNL_Y>
> .
>
