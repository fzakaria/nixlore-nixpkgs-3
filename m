From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add authorizedKeysCommand and authorizedKeysCommandUser options
Date: Thu, 12 Mar 2020 16:20:04 +0000
Message-ID: <82413.rc391735418@nixpkgs.nixlore.dev>
In-Reply-To: <82413.rc391710242@nixpkgs.nixlore.dev>
References: <82413@nixpkgs.nixlore.dev> <82413.rc391710242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82413#discussion_r391735418
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -485,6 +505,8 @@ in
>          PrintMotd no # handled by pam_motd
>  
>          AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
> +        AuthorizedKeysCommand ${cfg.authorizedKeysCommand}
> +        AuthorizedKeysCommandUser ${cfg.authorizedKeysCommandUser}

> But... mkBefore is defined as mkOrder 500, so this isn't an issue - the config is merged properly.

In theory it would be possible to prepend values with `mkOrder -1`, right? ;)
(haven't tested it though)

> On top of that the complexity of actually making the AuthorizedKeysCommand work on NixOS makes me think an entry in the release notes might be sufficient (because I assume not many people actually use this feature of openssh on NixOS).

Seems reasonable to me :+1:
