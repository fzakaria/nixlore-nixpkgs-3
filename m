From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot service doesn't start on reboot
Date: Mon, 19 Jan 2015 05:38:54 +0000
Message-ID: <5830.c70448434@nixpkgs.nixlore.dev>
In-Reply-To: <5830@nixpkgs.nixlore.dev>
References: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830#issuecomment-70448434
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -        startOn = "started networking";
> -        after = [ "network.target" ];
> - ```
>      wantedBy = [ "multi-user.target" ];
>   ```
> - ```
>      exec = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
>   ```
> -        serviceConfig = {
> -          ExecStart = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
> -          Restart = "always";
> -          RestartSec = "5s";
> -        };
>   +

Do I understand correctly that the first part on its own is not enough?
So it is introducing a timeout but tries to ensure the timeout is not 
abused?
