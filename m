From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN on 16.03-beta fails because it can't ask for a password.
Date: Thu, 17 Mar 2016 14:59:44 +0000
Message-ID: <13991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13991
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux NdNdNx 4.4.3 #1-NixOS SMP Thu Feb 25 20:01:36 UTC 2016 x86_64 GNU/Linux
  `
- System: `16.03.30.2068621 (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.03.30.2068621`
## Describe your issue here

After upgrading from 15.09 to 16.03-beta, openvpn units aren't able to ask for a password.
### Expected result

When running `start openvpn-myvpn` I am prompted for my VPN credentials.
### Actual result

OpenVPN fails with the following logs:

```
[grahamc@NdNdNx:~]$  start openvpn-myvpn
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ===
Authentication is required to start 'openvpn-myvpn.service'.
Multiple identities can be used for authentication:
 1.  System administrator (root)
 2.  grahamc
Choose identity to authenticate as (1-2): 2
Password: 
==== AUTHENTICATION COMPLETE ===
Job for openvpn-myvpn.service failed because the control process exited with error code. See "systemctl status openvpn-myvpn.service" and "journalctl -xe" for details.

[grahamc@NdNdNx:~]$ systemctl status openvpn-myvpn.service
● openvpn-myvpn.service - OpenVPN instance ‘myvpn’
   Loaded: loaded (/nix/store/6h7lhxr9m2kfwvlz4jrafds5yr12dwg6-unit-openvpn-myvpn.service/openvpn-myvpn.service; ba
   Active: inactive (dead)

Mar 17 09:48:18 NdNdNx openvpn[15546]: Thu Mar 17 09:48:18 2016 neither stdin nor stderr are a tty device, can't ask for Auth pas
Mar 17 09:48:18 NdNdNx openvpn[15546]: Thu Mar 17 09:48:18 2016 Exiting due to fatal error
Mar 17 09:48:18 NdNdNx systemd[1]: openvpn-myvpn.service: Main process exited, code=exited, status=1/FAILURE
Mar 17 09:48:18 NdNdNx systemd[1]: Failed to start OpenVPN instance ‘myvpn’.
Mar 17 09:48:18 NdNdNx systemd[1]: openvpn-myvpn.service: Unit entered failed state.
Mar 17 09:48:18 NdNdNx systemd[1]: openvpn-myvpn.service: Failed with result 'exit-code'.
Mar 17 09:48:19 NdNdNx systemd[1]: openvpn-myvpn.service: Service hold-off time over, scheduling restart.
Mar 17 09:48:19 NdNdNx systemd[1]: Stopped OpenVPN instance ‘myvpn’.
Mar 17 09:48:19 NdNdNx systemd[1]: openvpn-myvpn.service: Start request repeated too quickly.
Mar 17 09:48:19 NdNdNx systemd[1]: Failed to start OpenVPN instance ‘myvpn’.
```

On 15.09 I did have to run `sudo systemd-tty-ask-password-agent --watch` to be prompted for the password, however the new behavior is openvpn fails immediately.
### Steps to reproduce
1. Have a VPN which requires a username and password to log in, where the password is a rotating key and is not able to be saved in a credential file.
2. Use the configuration reference below ...
3. Attempt to connect

Configuration:

``` nix
  services.openvpn.servers.myvpn = {
    autoStart = false;
    config = ''
      client
      dev tun
      proto udp
      remote VPNDOMAIN 1194
      resolv-retry infinite
      nobind
      persist-key
      persist-tun
      key-direction 1
      comp-lzo
      verb 3
      auth-user-pass
      auth-nocache
      ca /root/vpn/myvpn/ca.crt
      cert /root/vpn/myvpn/cert.crt
      key /root/vpn/myvpn/key.key
      tls-auth /root/vpn/myvpn/ta.key
      reneg-sec 0
    '';
  };
```
### Temporary Workaround

Cat the service file and execute it manually:

```
/nix/store/7zigjvcbgfrs26a197bgswlr9clb402g-openvpn-2.3.8/sbin/openvpn --config /nix/store/2jh3wjhzrg96dryv4d3a7rcah3jz2z98-openvpn-config-myvpn
```

and it will connect and prompt for the password correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13991
