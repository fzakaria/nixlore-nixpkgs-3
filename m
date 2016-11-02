From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild doesn't log root cause of fail when services fails during activation
Date: Wed, 02 Nov 2016 16:21:48 +0000
Message-ID: <20099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20099
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I often do nixos-rebuild with wrong configuration. Malconfigured services (for example, nginx) output errors on system activation. Here is excerpt from one of my `nixops deploy`:
```
jolly.roger> ● nginx.service - Nginx Web Server
jolly.roger>    Loaded: loaded (/nix/store/k4nws8cksrzv2x7ns2qrhv8pb1xlxig8-unit-nginx.service/nginx.service; bad; vendor preset: enabled)
jolly.roger>    Active: failed (Result: start-limit-hit) since Wed 2016-11-02 15:24:40 UTC; 39s ago
jolly.roger>   Process: 21024 ExecStart=/nix/store/lsi5kh270laxx055isx0b6x25ih8fblx-nginx-1.10.1/bin/nginx -c /nix/store/5fq692qlk1hlwlrnw5h58y1ilj1idcg
jolly.roger>   Process: 21018 ExecStartPre=/nix/store/j18i59gli6w66khbn0dr5yh8d1sk9fa3-unit-script/bin/nginx-pre-start (code=exited, status=0/SUCCESS)
jolly.roger>  Main PID: 21024 (code=exited, status=1/FAILURE)
jolly.roger>
jolly.roger> Nov 02 15:24:29 jolly.roger systemd[1]: nginx.service: Unit entered failed state.
jolly.roger> Nov 02 15:24:29 jolly.roger systemd[1]: nginx.service: Failed with result 'exit-code'.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: Service hold-off time over, scheduling restart.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: Stopped Nginx Web Server.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: Start request repeated too quickly.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: Failed to start Nginx Web Server.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: Unit entered failed state.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: Failed with result 'start-limit-hit'.
jolly.roger> error: unable to activate new configuration
error: activation of 1 of 1 machines failed (namely on ‘jolly.roger’)
```

The problem is, I don't get the root cause in this output, but lots of duplication. Here is my transcript of above message:
```
jolly.roger> Nov 02 15:24:29 jolly.roger systemd[1]: nginx.service: failed!
jolly.roger> Nov 02 15:24:29 jolly.roger systemd[1]: nginx.service: failed!
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: failed, I'm going to restart it!
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: Stopped Nginx Web Server.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: failed!
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: Failed to start Nginx Web Server.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: failed!
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: Failed with result 'start-limit-hit'.
jolly.roger> error: unable to activate new configuration
```

Would be much greater if I got the root cause in this output:

```
jolly.roger> Nov 02 15:24:29 jolly.roger nginx[21024]: nginx: [warn] server name "http://example.com" has suspicious symbols in /nix/store/5fq692qlk1hlwlrnw5h58y1ilj1idcgd-nginx.conf:60
jolly.roger> Nov 02 15:24:29 jolly.roger nginx[21024]: nginx: [emerg] invalid URL prefix in /nix/store/5fq692qlk1hlwlrnw5h58y1ilj1idcgd-nginx.conf:69
jolly.roger> Nov 02 15:24:29 jolly.roger systemd[1]: nginx.service: Unit entered failed state.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: nginx.service: Service hold-off time over, scheduling restart.
jolly.roger> Nov 02 15:24:40 jolly.roger systemd[1]: Stopped Nginx Web Server.
jolly.roger> error: unable to activate new configuration
```

This isn't specific to nginx, I've seen this to many other services (for example, for containers).

Here are two issues:
1) too many duplicated "failed!" logs outputed
2) `stderr` isn't redirected as `err` priority to journald

PS. I have a fix for 2), but it requires lots of polishing

### Steps to reproduce

```
services.nginx.enable = true;
services.nginx.virtualHosts."bla".locations."/".proxyPass = "100";
```

## Technical details

nixos 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20099
