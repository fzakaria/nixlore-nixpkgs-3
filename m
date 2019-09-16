From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Allow to override serviceConfig
Date: Mon, 16 Sep 2019 15:10:29 +0000
Message-ID: <41446.c531821444@nixpkgs.nixlore.dev>
In-Reply-To: <41446@nixpkgs.nixlore.dev>
References: <41446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41446#issuecomment-531821444
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I managed to get around it, like so:
```
systemd.services = mapAttrs' systemdService cfg.platforms
      // runners cfg.platforms // timers cfg.platforms
      // {
        kibana.serviceConfig.ExecStart = lib.mkForce (kibanaExecStart cfg.platforms);
      }
```
where the `systemdService`, `runners`, `timers` are custom sets of systemd serviceconfigs and `cfg.platforms` holds my service-setup.

So if I do it in one go, this works.  If I try however to set the kibana serviceconfig afterwards, I'm stuck.
```
systemd.services = mapAttrs' systemdService cfg.platforms
      // runners cfg.platforms // timers cfg.platforms;
systemd.services.kibana.serviceConfig.ExecStart = lib.mkForce (kibanaExecStart cfg.platforms);
```
