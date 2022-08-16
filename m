From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: /var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied)
Date: Tue, 16 Aug 2022 03:47:11 +0000
Message-ID: <87698.c1216109517@nixpkgs.nixlore.dev>
In-Reply-To: <87698@nixpkgs.nixlore.dev>
References: <87698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87698#issuecomment-1216109517
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a tmpfiles rule based on the above suggestion in my configuration.nix and it seems to work.

```
systemd.tmpfiles.rules = [
    "Z '/var/cache/nginx' 0750 ${config.services.nginx.user} ${config.services.nginx.group} -"
  ];
```
