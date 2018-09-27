From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rspamd: sockets for socketActivation are not always correctly ordered
Date: Thu, 27 Sep 2018 12:53:49 +0000
Message-ID: <47421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47421
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

By default rspamd uses systemd socket activation to bind its workers.
This is done by `bind_socket = "systemd:$fd_number";`.
However when specified your own workers with socket the order of file descriptors is not correct.
In my case the controller responsible for the web/rest interface received the milter proxy socket.



### Steps to reproduce

```
  services.rspamd = {
    enable = true;
    socketActivation = true;
    workers.controller = {};
    workers.rspamd_proxy = {
      type = "proxy";
      extraConfig = ''
        milter = yes; # Enable milter mode
        timeout = 120s; # Needed for Milter usually
        upstream "local" {
          default = yes;
          self_scan = yes; # Enable self-scan
        }
        count = 1; # Do not spawn too many processes of this type
      '';
      bindSockets = [{
        socket = "/run/rspamd.sock";
        mode = "0666";
        owner = "rspamd";
        group = "rspamd";
      }];
    };
  };
  services.postfix.extraConfig = ''
    smtpd_milters = unix:/run/rspamd.sock
    milter_default_action = accept
  '';

```

In this case `controller` will receive the milter socket from `rspam_proxy` instead of its http socket.
This will make milter clients such as postfix fail when delivering messages.

```
$ systemctl cat rspamd-rspam_proxy-1.socket
[Unit]
Description=Rspamd socket 1 for worker rspamd_proxy
[Socket]
Service=rspamd.service
SocketGroup=rspamd
SocketMode=0666
SocketUser=rspamd
ListenStream=/run/rspamd.sock
```

```
$ systemctl cat rspamd-controller-1.socket
[Unit]
Description=Rspamd socket 1 for worker controller
[Socket]
Service=rspamd.service
ListenStream=127.0.0.1:11334
ListenStream=[::1]:11334
```

Postfix will fail with the following message when trying to connect:

```
Sep 27 11:57:43 eve postfix/smtpd[27863]: warning: milter unix:/run/rspamd.sock: unreasonable packet length: 1213486160 > 1073741823
Sep 27 11:57:43 eve postfix/smtpd[27863]: warning: milter unix:/run/rspamd.sock: read error in initial handshake
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47421
