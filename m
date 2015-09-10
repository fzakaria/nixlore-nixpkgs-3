From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN service doesn't fail if there are startup errors
Date: Thu, 10 Sep 2015 11:59:39 +0000
Message-ID: <9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9774
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the example config on http://nixos.org/nixos/manual/ch-options.html#opt-services.openvpn.servers but accidentally didn't write the full path for the static key. Checking `journalctl -u openvpn-server.service` reveals

```
Sep 10 13:52:14 myserver.mydomain systemd[1]: Starting OpenVPN instance ‘server’...
Sep 10 13:52:14 myserver.mydomain openvpn[13349]: Options error: --secret fails with 'static.key': No such file or directory
Sep 10 13:52:14 myserver.mydomain openvpn[13349]: Options error: Please correct these errors.
Sep 10 13:52:14 myserver.mydomain openvpn[13349]: Use --help for more information.
Sep 10 13:52:14 myserver.mydomain systemd[1]: openvpn-server.service: main process exited, code=exited, status=1/FAILURE
Sep 10 13:52:14 myserver.mydomain systemd[1]: Failed to start OpenVPN instance ‘server’.
Sep 10 13:52:14 myserver.mydomain systemd[1]: Unit openvpn-server.service entered failed state.
Sep 10 13:52:14 myserver.mydomain systemd[1]: openvpn-server.service failed.
Sep 10 13:52:14 myserver.mydomain systemd[1]: openvpn-server.service holdoff time over, scheduling restart.
Sep 10 13:52:14 myserver.mydomain systemd[1]: Stopping OpenVPN instance ‘server’...
Sep
```

This is despite `nixos-rebuild switch` claiming to have succeeded. It seems like `nixos-rebuild switch` should have failed because the service was unable to start up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9774
