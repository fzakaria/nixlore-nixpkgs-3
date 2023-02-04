From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs run via systemd [user] services see substantially different environment
Date: Sat, 04 Feb 2023 14:37:17 +0000
Message-ID: <7329.c1416769412@nixpkgs.nixlore.dev>
In-Reply-To: <7329@nixpkgs.nixlore.dev>
References: <7329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7329#issuecomment-1416769412
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to change 

```nix
  environment.etc."update.sh" = {
    mode = "0555";
    text = ''
      #!/bin/sh

      cd /var/www/production
      git fetch
      UPSTREAM=''${1:-'@{u}'}
      LOCAL=$(git rev-parse @)
      REMOTE=$(git rev-parse "$UPSTREAM")
      BASE=$(git merge-base @ "$UPSTREAM")

      if [ $LOCAL = $REMOTE ]; then
          echo "À jour"
      elif [ $LOCAL = $BASE ]; then
          git pull
          npm run build
      elif [ $REMOTE = $BASE ]; then
          echo "Need to push"
      else
          echo "Diverged"
      fi
    '';
  };

  systemd = {
    timers.git-updater = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnStartupSec = 60;
        OnUnitInactiveSec = 60;
      };
    };

    services.git-updater = {
      serviceConfig = {
        Type = "oneshot";
        User = "jalil";
        Group = "users";
      };
      path = [ pkgs.git pkgs.openssh pkgs.nodejs ];
      script = ''
        ${pkgs.bash}/bin/bash /etc/update.sh
      '';
    };
  };

```

to 

```nix
// same environment.etc."update.sh"

  systemd = {
    timers.git-updater = {
      wantedBy = [ "timers.target" ];
      timerConfig = {
        OnStartupSec = 60;
        OnUnitInactiveSec = 60;
      };
    };

    services.git-updater = {
      serviceConfig = {
        Type = "oneshot";
        User = "jalil";
        Group = "users";
      };
      path = [ pkgs.git pkgs.openssh pkgs.nodejs ];
      script = "${pkgs.bash}/bin/bash -c 'source ${config.system.build.setEnvironment}; exec /etc/update.sh'";
    };
  };

```

to avoid a strange npm internal error :

```
systemd[1]: Starting git-updater.service...
git-updater-start[1105]:    f986507..d9f6009  main       -> origin/main
git-updater-start[1120]: Mise à jour f986507..d9f6009
git-updater-start[1120]: Fast-forward
git-updater-start[1120]:  1 file changed, 1 insertion(+), 1 deletion(-)
git-updater-start[1122]: > npm run clean && npm run build
git-updater-start[1122]: npm ERR! code ENOENT
git-updater-start[1122]: npm ERR! syscall spawn sh
git-updater-start[1122]: npm ERR! path /var/www/production
git-updater-start[1122]: npm ERR! errno -2
git-updater-start[1122]: npm ERR! enoent spawn sh ENOENT
git-updater-start[1122]: npm ERR! enoent This is related to npm not being able to find a file.
git-updater-start[1122]: npm ERR! enoent
git-updater-start[1122]: npm ERR! A complete log of this run can be found in:
git-updater-start[1122]: npm ERR!     /home/jalil/.npm/_logs/2023-02-04T13_33_06_175Z-debug-0.log
systemd[1]: git-updater.service: Deactivated successfully.
systemd[1]: Finished git-updater.service.
systemd[1]: git-updater.service: Consumed 1.039s CPU time, received 11.0K IP traffic, sent 10.5K IP traffic.
```

Thanks for the tip @anderspapitto !
