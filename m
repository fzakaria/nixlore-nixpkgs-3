From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nginx master process as root no longer works correctly
Date: Sat, 11 Apr 2020 00:59:15 +0000
Message-ID: <84391.c612285355@nixpkgs.nixlore.dev>
In-Reply-To: <84391@nixpkgs.nixlore.dev>
References: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391#issuecomment-612285355
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I have checked your approach now on my staging deployment; it works (with the typo removed). What we should add to the changelog:

```
services.nginx.appendConfig = let cfg = config.services.nginx; in ''user ${cfg.user} ${cfg.group};'';
systemd.services.nginx.serviceConfig.User = lib.mkForce "root";
```
