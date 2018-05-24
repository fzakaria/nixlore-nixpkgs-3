From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Thu, 24 May 2018 17:48:20 +0000
Message-ID: <33673.c391802103@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-391802103
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phile314-fh  - looks like you did it manually. With @cleverca22's help I managed to resolve this by adding:

        serviceConfig.PermissionsStartOnly = true

and
        
        preStart = ''
          if [ ! -d ${cfg.notebookDir} ]; then
            mkdir -p ${cfg.notebookDir}
          fi
          chown ${cfg.user}:${cfg.group} ${cfg.notebookDir}
        '';

to `systemd.services.jupyter`.

@aborsu  - its probably easiest if you add it yourself to the PR?
