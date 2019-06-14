From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ip rule` not working on ARM64, `sslh.transparent` broken
Date: Fri, 14 Jun 2019 10:41:06 +0000
Message-ID: <61602.c502061343@nixpkgs.nixlore.dev>
In-Reply-To: <61602@nixpkgs.nixlore.dev>
References: <61602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61602#issuecomment-502061343
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarSoft thanks for the report :)

Could you paste the output of the following command (unfortunately I don't have an aarch64 device/VM yet)?:
```bash
zcat /proc/config.gz| grep -E 'CONFIG_IP(V6)?_MULTIPLE_TABLES'
```

On x86_64 this should output:
```
CONFIG_IP_MULTIPLE_TABLES=y
CONFIG_IPV6_MULTIPLE_TABLES=y
```
But on aarch64 `CONFIG_IP_MULTIPLE_TABLES` is probably not enabled.
