From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ssh config in nova image
Date: Sat, 07 Oct 2017 12:26:22 +0000
Message-ID: <30182.rc143329588@nixpkgs.nixlore.dev>
In-Reply-To: <30182.patch.db6fa826e337@nixpkgs.nixlore.dev>
References: <30182@nixpkgs.nixlore.dev> <30182.patch.db6fa826e337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30182#discussion_r143329588
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nova-config.nix b/nixos/modules/virtualisation/nova-config.nix
> @@ -24,7 +24,7 @@ with lib;
>      # Allow root logins
>      services.openssh = {
>        enable = true;
> -      permitRootLogin = "prohibit-password";
> +      permitRootLogin = "without-password";

Now I remember. `prohibit-password` was introduced later in sshd as an less ambitious alias for `without-password`.
So both options have the same effect.
