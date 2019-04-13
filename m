From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sat, 13 Apr 2019 23:41:45 +0000
Message-ID: <57429.c482898814@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-482898814
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden unfortunately `reloadIfChanged` isn't correct name, as service can be restarted instead of reloaded. So
```
services.nginx.exposeConfig = true;
systemd.services.nginx.reloadIfChanged = false;
```
and
```
services.nginx.exposeConfig = true;
systemd.services.nginx.reloadIfChanged = true;
```
have different behavior. In both cases config will be reloaded, but in second case service will never be restarted.

I also think about making `exposeConfig` internal and true by default. Not sure people like such breaking changes, but I hope most will be fine with that. @fpletz @Mic92 ?

>  Is this a use-case where relying on stateVersion is an option?

no, it was stated a few times already that `stateVersion` is not `schemaVersion`.
