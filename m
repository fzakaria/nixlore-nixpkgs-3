From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the descriptions and examples
Date: Sat, 23 Dec 2017 20:54:53 +0000
Message-ID: <33015.rc158589127@nixpkgs.nixlore.dev>
In-Reply-To: <33015.patch.20fbc8368f82@nixpkgs.nixlore.dev>
References: <33015@nixpkgs.nixlore.dev> <33015.patch.20fbc8368f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33015#discussion_r158589127
X-GitHub-Login: primeos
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

`permissions = "u+rx,g+rx";`

@Mic92 BTW is there any specific reason to require the `sway` group here? Normally I would expect `user=root`, `group=root` and `u=rx,go=x` so that every user could execute Sway. Are there any security concerns or did I miss something else?
