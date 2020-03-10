From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Tue, 10 Mar 2020 16:53:13 +0000
Message-ID: <80904.rc390462744@nixpkgs.nixlore.dev>
In-Reply-To: <80904.patch.bb7ad853fbcb@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev> <80904.patch.bb7ad853fbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#discussion_r390462744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -448,7 +448,7 @@ in
>        #tcpcryptd = 93; # unused
>        firebird = 95;
>        keys = 96;
> -      #haproxy = 97; # DynamicUser as of 2019-11-08
> +      haproxy = 97;

We probably don't need to allocate a fixed uid/gid though. All files could be chowned at startup.
