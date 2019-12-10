From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Tue, 10 Dec 2019 13:05:45 +0000
Message-ID: <75103.rc356024614@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355048879@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355048879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r356024614
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,90 @@
> [...]
> +      requires = [ "spacecookie.socket" ];
> +
> +      preStart = ''
> +        mkdir -p ${cfg.root}
> +        chown ${cfg.user}:${cfg.user} ${cfg.root}
> +      '';
> +
> +      serviceConfig = {

> You can set a User and Group value with DynamicUser. I wonder if that would work or not... it does with mysql iirc.

That does not work, as `spacecookie.socket` is set up before the user and group which is only created, when the service is actually started.

This results in the following error for `spacecookie.socket`:

```
Dec 10 14:04:50 wolfgang systemd[1]: Starting Socket for the Spacecookie Gopher Server.
Dec 10 14:04:50 wolfgang systemd[2372]: spacecookie.socket: Failed to resolve user spacecookie: No such process
Dec 10 14:04:50 wolfgang systemd[1]: spacecookie.socket: Control process exited, code=exited, status=217/USER
Dec 10 14:04:50 wolfgang systemd[1]: spacecookie.socket: Failed with result 'exit-code'.
Dec 10 14:04:50 wolfgang systemd[1]: Failed to listen on Socket for the Spacecookie Gopher Server.
```
