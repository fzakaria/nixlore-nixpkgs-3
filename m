From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 17 Mar 2019 13:24:50 +0000
Message-ID: <56265.rc266239290@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc261107545@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc261107545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r266239290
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

The slurm test runs. I think this solution is OK now.
