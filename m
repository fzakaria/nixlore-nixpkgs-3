From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the descriptions and examples
Date: Sun, 24 Dec 2017 10:54:07 +0000
Message-ID: <33015.rc158599419@nixpkgs.nixlore.dev>
In-Reply-To: <33015.rc158589127@nixpkgs.nixlore.dev>
References: <33015@nixpkgs.nixlore.dev> <33015.rc158589127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33015#discussion_r158599419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -56,7 +66,7 @@ in
>      environment.systemPackages = [ swayJoined ] ++ cfg.extraPackages;
>      security.wrappers.sway = {
>        program = "sway-setcap";
> -      source = "${sway}/bin/sway";
> +      source = "${swayPackage}/bin/sway";
>        capabilities = "cap_sys_ptrace,cap_sys_tty_config=eip";
>        owner = "root";
>        group = "sway";

This would grant every user to get the `ptrace` capability and therefor potentially control every other process regardless of uid/gid (through ptracing sway). Therefore it should be handled with care.
