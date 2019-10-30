From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-cron with ssh transport cannot find ssh
Date: Wed, 30 Oct 2019 16:30:46 +0000
Message-ID: <72309.c547995109@nixpkgs.nixlore.dev>
In-Reply-To: <72309@nixpkgs.nixlore.dev>
References: <72309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72309#issuecomment-547995109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it would probably also be good
if the ssh was automatically set up as recommended

something like

    systemd.services.munin-cron-init = {
      description = "munin-cron-init";
      wantedBy = ["munin-cron.service"];
      unitConfig.RequiresMountsFor = "/var/lib/munin";
      script = ''
        if ! test -d ~munin/.ssh; then
          mkdir ~munin/.ssh
        fi
        if ! test -f ~munin/.ssh/id_ed25519; then
          ${pkgs.openssh}/bin/ssh-keygen \
            -t ed25519 \
            -f ~munin/.ssh/id_ed25519 \
            -N ""
        fi
        cat > ~munin/.ssh/config <<EOF
          # do not edit this automatically updated file
          Host *
            BatchMode=yes
            ConnectTimeout=10
            EscapeChar=none
            ExitOnForwardFailure=yes
            ForwardAgent=no
            ForwardX11=no
            IdentitiesOnly=yes
            PasswordAuthentication=no
            RequestTTY=no
            StrictHostKeyChecking=no
            User munin
        EOF
      '';
      serviceConfig = {
        User = "munin";
        Type = "oneshot";
        RemainAfterExit = true;
      };
    };

maybe User should be also configurable
and not hardcoded to munin
