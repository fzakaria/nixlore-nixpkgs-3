From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Fri, 15 Jul 2016 19:11:46 +0000
Message-ID: <10492.c233044676@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-233044676
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I tried the latter solution with a minor adjustment 

```
systemd.services.docker.after = ["var-lib-docker.mount"];
```

_it wants an array of string_

and it works. That said, I'm wondering if this should be part of the configuration for docker.nix, so that others don't run into this issue?
