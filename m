From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/geoclue2: restructure module made by worldofpeace
Date: Thu, 02 May 2019 00:24:29 +0000
Message-ID: <60681.c488516852@nixpkgs.nixlore.dev>
In-Reply-To: <60681@nixpkgs.nixlore.dev>
References: <60681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60681#issuecomment-488516852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I would appreciate if somebody could help me with finding a fix for the following problem:
> When the service configuration is changed, the `/etc/geoclue/geoclue.conf` file gets changed, but the geoclue service does not restart. (because nixos does not know that this service depends on the file)

maybe
```
systemd.services.geoclue.restartTriggers = [ "/etc/geoclue/geoclue.conf" ];
```

Though I don't know how geoclue handles changes to the config file, and just maybe reloads as expected?
