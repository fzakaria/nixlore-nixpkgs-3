From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: unnecessary lego run when lego renew fails
Date: Wed, 17 Jun 2020 15:09:58 +0000
Message-ID: <86184.c645434825@nixpkgs.nixlore.dev>
In-Reply-To: <86184@nixpkgs.nixlore.dev>
References: <86184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86184#issuecomment-645434825
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found another scenario to reproduce this problem.

On my server, I am setting the networking configuration statically which leads to the `network-online.target` being reached quickly, even before the network is actually operational (read [here](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/) to understand why).

So in my case, at **every** boot, I have a ACME service that starts before the network is operational. That translates into:

```journal
[root@myhost:~]# journalctl -u acme-example.com.service -b
-- Logs begin at Fri 2020-01-31 09:26:25 UTC, end at Wed 2020-06-17 14:45:49 UTC. --
Jun 17 14:40:28 myhost systemd[1]: Starting Renew ACME Certificate for example.com...
Jun 17 14:40:45 myhost acme-example.com[1746]: 2020/06/17 14:40:45 Could not create client: get directory at 'https://acme-staging-v02.api.letsencrypt.org/directory': Get "https://acme-staging-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-staging-v02.api.letsencrypt.org: device or resource busy
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] acme: Obtaining bundled SAN certificate
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] AuthURL: https://acme-staging-v02.api.letsencrypt.org/acme/authz-v3/123
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] acme: authorization already valid; skipping challenge
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] acme: Validations succeeded; requesting certificates
Jun 17 14:40:52 myhost acme-example.com[2016]: 2020/06/17 14:40:52 [INFO] [example.com] Server responded with a certificate.
Jun 17 14:40:52 myhost systemd[1]: acme-example.com.service: Succeeded.
Jun 17 14:40:52 myhost systemd[1]: Finished Renew ACME Certificate for example.com.
Jun 17 14:40:52 myhost systemd[1]: acme-example.com.service: Consumed 334ms CPU time, received 13.9K IP traffic, sent 6.0K IP traffic.
```

So at **every** boot, the `lego renew` fails:

```journal
Jun 17 14:40:45 myhost acme-example.com[1746]: 2020/06/17 14:40:45 Could not create client: get directory at 'https://acme-staging-v02.api.letsencrypt.org/directory': Get "https://acme-staging-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-staging-v02.api.letsencrypt.org: device or resource busy
```
… and then the `lego run` runs:


```journal
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] acme: Obtaining bundled SAN certificate
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] AuthURL: https://acme-staging-v02.api.letsencrypt.org/acme/authz-v3/123
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] acme: authorization already valid; skipping challenge
Jun 17 14:40:51 myhost acme-example.com[2016]: 2020/06/17 14:40:51 [INFO] [example.com] acme: Validations succeeded; requesting certificates
Jun 17 14:40:52 myhost acme-example.com[2016]: 2020/06/17 14:40:52 [INFO] [example.com] Server responded with a certificate.
```

 Needless to say, I reach the [Duplicate Certificate limit of 5 per week](https://letsencrypt.org/docs/rate-limits/) very quickly.
