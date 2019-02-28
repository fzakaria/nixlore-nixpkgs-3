From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 28 Feb 2019 09:24:55 +0000
Message-ID: <56265.rc261107545@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r261107545
X-GitHub-Login: markuskowa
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

I am not familiar yet with the new tmpfiles feature but the man page of 'tmpfiles.d' states for `e`:
> Similar to d, but the directory will not be created if it does not exist

`cfg.password` is a file not a directory. Is this the right way to to do it?
