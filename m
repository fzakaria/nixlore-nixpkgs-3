From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Thu, 28 Feb 2019 19:24:53 +0000
Message-ID: <56265.rc261347358@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r261347358
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -87,6 +87,10 @@ in
>  
>      users.groups."${cfg.group}" = {};
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.home}' - ${cfg.user} ${cfg.group} - -"

Wouldn't [`createHome`](https://nixos.org/nixos/options.html#users.users.%3Cname%3F%3E.createhome) be better here?
