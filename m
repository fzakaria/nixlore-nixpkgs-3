From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildkite-agent service: declarative hooks and extraConfig option
Date: Tue, 20 Feb 2018 08:28:16 +0000
Message-ID: <35129.rc169244646@nixpkgs.nixlore.dev>
In-Reply-To: <35129.rc169050328@nixpkgs.nixlore.dev>
References: <35129@nixpkgs.nixlore.dev> <35129.rc169050328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35129#discussion_r169244646
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -101,7 +197,7 @@ in
>  
>      systemd.services.buildkite-agent =
>        let copy = x: target: perms:
> -                 "cp -f ${x} ${target}; ${pkgs.coreutils}/bin/chmod ${toString perms} ${target}; ";
> +                 "${pkgs.coreutils}/bin/cp -f ${x} ${target}; ${pkgs.coreutils}/bin/chmod ${toString perms} ${target}; ";

Good idea, thanks. I have fixed that.
