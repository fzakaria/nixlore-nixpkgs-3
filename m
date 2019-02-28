From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 28 Feb 2019 23:07:31 +0000
Message-ID: <56265.rc261423162@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc261107545@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc261107545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r261423162
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
> @@ -43,25 +43,22 @@ in
>  
>      users.groups.munge = {};
>  
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/munge 0711 munge munge - -"
> +      "d /run/munge - munge munge - -"
> +      "e '${cfg.password} 0400 - - - -"

@markuskowa I guess I thought that would apply to files as well, but reading the docs again it does not state that. I've replaced that commit with this: https://github.com/NixOS/nixpkgs/pull/56265/commits/f4961c681228ae2a4f586f333d87826a20aeb7c5

How does that look?
