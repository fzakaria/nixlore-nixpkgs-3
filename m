From: "lhecker" <lhecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/firewalld: Fix zones not allowing for target=default
Date: Sat, 19 Dec 2026 14:17:24 +0000
Message-ID: <600389.rc4988257100@nixpkgs.nixlore.dev>
In-Reply-To: <600389.patch.74476ded991a@nixpkgs.nixlore.dev>
References: <600389@nixpkgs.nixlore.dev> <600389.patch.74476ded991a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389#discussion_r4988257100
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -235,6 +236,7 @@ in
>          forward = true;
>        };
>        block = {
> +        target = "%%REJECT%%";

@Prince213 I have now contained the change in a `stateVersion` check. However, this can _technically_ break existing code if someone just so happened to override the `drop.target`. Is that okay? Should it use `mkDefault`? 🙈
