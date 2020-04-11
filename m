From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running nginx master process as root no longer works correctly
Date: Sat, 11 Apr 2020 00:11:06 +0000
Message-ID: <84391.c612275270@nixpkgs.nixlore.dev>
In-Reply-To: <84391@nixpkgs.nixlore.dev>
References: <84391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84391#issuecomment-612275270
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> services.nginx.appendConfig = let cfg = config.services.nginx; in ''user ${cfg.user} ${cfg.group};'';
> systemd.services.ngnix.serviceConfig.User = lib.mkForce "root";
> ```

@aanderse What an evil typo! `ngnix` -> `nginx` :fire: 

NixOS does not complain when options on non-existent systemd services are set (should it?) -- that took a while to figure out :grin:
