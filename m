From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Tue, 23 Jun 2015 13:53:43 +0000
Message-ID: <1868.c114513599@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-114513599
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simpler solution would be to patch Glibc to make the location of `/etc/passwd` overridable at runtime. For instance, if Glibc respected the variable `GLIBC_ETC_PASSWD`, then Nix could point it to some dummy file containing an entry for the calling user:
```
nixbld:x:<UID>:<GID>:Nix build user:...
```
where `<UID>` and `<GID>` are the uid/gid under which the build runs. So then `getpwuid()` would succeed, always returning `nixbld`.

Such a patch might even be acceptable upstream, since there is precedent (the location of `/etc/host.conf` can be overriden using `$RESOLV_HOST_CONF`).
