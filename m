From: "bluecmd" <bluecmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Mon, 06 Jun 2022 13:30:55 +0000
Message-ID: <64965.c1147450703@nixpkgs.nixlore.dev>
In-Reply-To: <64965@nixpkgs.nixlore.dev>
References: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-1147450703
X-GitHub-Login: bluecmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant in 22.05. I am confirming that with a clean install, trying to set up L2TP/IPsec VPNs fail with the following indicator:

```
Jun 06 14:55:06 stereolith charon[6662]: 05[CFG] received stroke: add connection 'ab4eabdb-e992-48f8-8b2c-69abc91a1eeb'
Jun 06 14:55:06 stereolith charon[6662]: 05[CFG] added configuration 'ab4eabdb-e992-48f8-8b2c-69abc91a1eeb'
Jun 06 14:55:07 stereolith charon[6662]: 07[CFG] rereading secrets
Jun 06 14:55:07 stereolith charon[6662]: 07[CFG] loading secrets from '/nix/store/agdfkxnyhanhcmby4mh5jv4ya7aah4h2-strongswan-5.9.5/etc/ipsec.secrets'
Jun 06 14:55:07 stereolith charon[6662]: 07[CFG] expanding file expression '/etc/ipsec.secrets' failed
Jun 06 14:55:07 stereolith charon[6662]: 09[CFG] received stroke: initiate 'ab4eabdb-e992-48f8-8b2c-69abc91a1eeb'
Jun 06 14:55:07 stereolith charon[6662]: 11[IKE] initiating Main Mode IKE_SA ab4eabdb-e992-48f8-8b2c-69abc91a1eeb[1] to xxxx
Jun 06 14:55:07 stereolith charon[6662]: 11[IKE] initiating Main Mode IKE_SA ab4eabdb-e992-48f8-8b2c-69abc91a1eeb[1] to xxxx
Jun 06 14:55:07 stereolith charon[6662]: 11[ENC] generating ID_PROT request 0 [ SA V V V V V ]
..
Jun 06 14:55:07 stereolith charon[6662]: 12[IKE] received FRAGMENTATION vendor ID
Jun 06 14:55:07 stereolith charon[6662]: 13[ENC] parsed ID_PROT response 0 [ KE No NAT-D NAT-D ]
Jun 06 14:55:07 stereolith charon[6662]: 13[IKE] no shared key found for 'xxx'[xxxx] - '%any'[xxxx]
Jun 06 14:55:07 stereolith charon[6662]: 13[IKE] no shared key found for xxxxx - xxxxx
Jun 06 14:55:07 stereolith charon[6662]: 13[ENC] generating INFORMATIONAL_V1 request 2829213968 [ N(INVAL_KE) ]
Jun 06 14:55:07 stereolith charon[6662]: 13[NET] sending packet: from xxxx[500] to xxxxx[500] (56 bytes)
```

`sudo touch /etc/ipsec.secrets` fixed the issue for me straight away as well.
