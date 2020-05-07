From: "mehdielaissi" <mehdielaissi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewerd.service: Can't open PID file /run/teamviewerd.pid (yet?) after start: No such file or directory
Date: Thu, 07 May 2020 14:50:46 +0000
Message-ID: <44307.c625302943@nixpkgs.nixlore.dev>
In-Reply-To: <44307@nixpkgs.nixlore.dev>
References: <44307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44307#issuecomment-625302943
X-GitHub-Login: mehdielaissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried this in my local configuration and warning was removed on starts/restarts:
> 
> ```
>   systemd.services.teamviewerd.serviceConfig = lib.mkForce {
>         Type = "forking";
>         ExecStart = "${pkgs.teamviewer}/bin/teamviewerd daemon start";
>         GuessMainPID = true;
>         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
>         Restart = "on-abort";
>         StartLimitInterval = "60";
>         StartLimitBurst = "10";
>   };
> ```

Sorry I have the same issue in Teamviewer 15 and I want to try this soluion, but im a little new with linux, please where can I find this config file?
