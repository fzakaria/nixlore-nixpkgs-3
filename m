From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenVPN service does not reconnect from suspend
Date: Wed, 19 Dec 2018 15:49:51 +0000
Message-ID: <52528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
services.openvpn.* creates a usable VPN connection but only when manually {re}starting the service. On my Purism 13 laptop, both a cold boot fails with `start request repeated too quickly` and when the service attempts to reconnect after a suspend. The service never attempts to reconnect from a failed state unless I manually intervene.

## Technical details

When woken from suspend, `systemctl status openvpn-{name}.service` reports:
```
Dec 18 21:59:26 arha systemd[1]: openvpn-windscribe.service: Service RestartSec=100ms expired, scheduling restart.
Dec 18 21:59:26 arha systemd[1]: openvpn-windscribe.service: Scheduled restart job, restart counter is at 5.
Dec 18 21:59:26 arha systemd[1]: Stopped OpenVPN instance ‘windscribe’.
Dec 18 21:59:26 arha systemd[1]: openvpn-windscribe.service: Start request repeated too quickly.
Dec 18 21:59:26 arha systemd[1]: openvpn-windscribe.service: Failed with result 'exit-code'.
Dec 18 21:59:26 arha systemd[1]: Failed to start OpenVPN instance ‘windscribe’.
```
My configuration:
```
    openvpn.servers = {
          windscribe = {
            config = ''
              client
              dev tun
              proto tcp
              remote pl.windscribe.com 443

              nobind

              --auth-user-pass /home/taohansen/windscribe-pass.txt
              auth-nocache

              resolv-retry infinite

              auth SHA512
              cipher AES-256-CBC
              comp-lzo
              verb 2
              mute-replay-warnings
              remote-cert-tls server
              persist-key
              persist-tun

              key-direction 1

              <ca>
              -----BEGIN CERTIFICATE-----
              {ca}
              -----END CERTIFICATE-----
              </ca>
              <tls-auth>
              -----BEGIN OpenVPN Static key V1-----
              {tls}
              -----END OpenVPN Static key V1-----
              </tls-auth>
            '';
            autoStart = true;
            updateResolvConf = true;
            };
          };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52528
