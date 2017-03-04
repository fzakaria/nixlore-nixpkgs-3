From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sat, 04 Mar 2017 01:23:03 +0000
Message-ID: <23431.c284114292@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284114292
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update-dnscrypt-resolvers's log is basically this over and over:

```
-- Reboot --
Mar 01 09:53:53 spaceserv.spacekitteh.moe systemd[1]: Started Update list of DNSCrypt resolvers.
Mar 01 09:53:53 spaceserv.spacekitteh.moe update-dnscrypt-resolvers-start[1780]: curl: (6) Couldn't resolve host 'download.dnscrypt.org'
Mar 01 09:53:53 spaceserv.spacekitteh.moe systemd[1]: update-dnscrypt-resolvers.service: Main process exited, code=exited, status=6/NOTCONFIGURED
Mar 01 09:53:53 spaceserv.spacekitteh.moe systemd[1]: update-dnscrypt-resolvers.service: Unit entered failed state.
Mar 01 09:53:53 spaceserv.spacekitteh.moe systemd[1]: update-dnscrypt-resolvers.service: Failed with result 'exit-code'.

```

The contents of /var/lib/dnscrypt-proxy contains `dnscrypt-resolvers.csv` and `dnscrypt-resolvers.csv.minisig`; both appear to be intact. 

(ccing @cleverca22 )
