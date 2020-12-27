From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Sun, 27 Dec 2020 00:07:42 +0000
Message-ID: <53852.c751409369@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-751409369
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Edit:** Another key problem is that `serviceConfig` is an attrset, so you cannot use it to do what systemd allows: Creating multiple `ExecStart` lines


> I'm trying to package a Django app, and need to make its `/static/` subdir (which is in `/var`, not in the nix store) world-readable recursively so that nginx can read it.



I think a workaround for that is to use 1 `ExecStart` line and separate the invocations by ` ; ` (with spaces left and right of it). That way, `+` can be used to run some of those invocations as root. [Example from here](
https://github.com/nh2/u51/blob/4cfa62aef1f08b3271cc701072c289499aa52863/nix/nixos/modules/services/u51.nix#L78):

```
ExecStart = "+${u51PermsScript} ; ${managepyScript}";
```
