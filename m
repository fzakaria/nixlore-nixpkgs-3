From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarting nginx hangs forever
Date: Fri, 29 Dec 2017 15:46:55 +0000
Message-ID: <33172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33172
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On one of my servers, when I deploy it with `nixops`, or simply run `systemctl restart nginx.service` (which nixops also calls), that just hangs without any output.

`systemctl status nginx.service` says:

```
● nginx.service - Nginx Web Server
  Loaded: loaded (/nix/store/0047j5y9c7g7dfmq8y5ikqfrzdk0ijyc-unit-nginx.service/nginx.service; enabled; vendor preset: enabled)
  Active: inactive (dead) since Fri 2017-12-29 15:34:44 UTC; 1min 37s ago
Main PID: 20703 (code=exited, status=0/SUCCESS)

Dec 29 15:34:43 node-1 systemd[1]: nginx.service: Current command vanished from the unit file, execution of the command list won't be resumed.
Dec 29 15:34:43 node-1 nginx[20703]: 2017/12/29 15:34:43 [error] 20712#20712: *435807 connect() failed (111: Connection refused) while connecting to upstream, cli
Dec 29 15:34:43 node-1 nginx[20703]: 2017/12/29 15:34:43 [error] 20712#20712: *435808 connect() failed (111: Connection refused) while connecting to upstream, cli
Dec 29 15:34:44 node-1 systemd[1]: Stopping Nginx Web Server...
Dec 29 15:34:44 node-1 systemd[1]: Stopped Nginx Web Server.
```

The weird thing here is that there's no `Starting ...` line after the `Stopped ...` line, so I'm wondering if this is a systemd bug or a bug in my config or NixOS's way of configuring nginx in this case.

I'm also not sure why I'm getting `Current command vanished from the unit file` here.

### Steps to reproduce

Not sure yet.

## Technical details

On top of nixpkgs commit a2845aa0327713f5ca1a0631241559fe7950b203.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33172
