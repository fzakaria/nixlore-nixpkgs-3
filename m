From: "canuck64" <canuck64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl start openvpn does not prompt for password
Date: Mon, 11 Nov 2013 19:48:38 +0000
Message-ID: <1203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1203
X-GitHub-Login: canuck64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run into an issue wherein systemctl does not pass the openvpn password prompt to the terminal when the service is started.  I have it configured in a lb-openvpn.nix which looks like this:

```
{ pkgs, ... }:

{

  boot.kernelModules = [ "tun" ];
  services.openvpn.servers.lb.config =
    ''
      client
      remote vpn.predictix.com
      dev tun
      proto tcp-client
      port 8080
      comp-lzo 
      up-restart
      ca /home/lbuser/vpnCert/ca.crt
      cert /home/lbuser/vpnCert/Chris_Petitpas2.crt
      key /home/lbuser/vpnCert/Chris_Petitpas2.key
    '';

  services.openvpn.servers.lb.up =
    ''
      echo "nameserver $nameserver" | ${pkgs.openresolv}/sbin/resolvconf -m 0 -a "$dev" --askpass
      ${pkgs.openresolv}/sbin/resolvconf -u
    '';

  services.openvpn.servers.lb.down =
    ''
      ${pkgs.openresolv}/sbin/resolvconf -d "$dev"
    '';

  services.openvpn.servers.lb.autoStart = true;
```

The addition of the "--askpass" results in the prompt for password but it only occurs during nixos-rebuild and not for systemctl start.  Originally I had autoStart = false but with this issue the only way I can get connected is to use autoStart = true and run a nixos-rebuild to get the pw prompt.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1203
