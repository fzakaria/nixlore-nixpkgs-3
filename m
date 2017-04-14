From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Errored new units don't appear during nixos-switch
Date: Fri, 14 Apr 2017 12:35:48 +0000
Message-ID: <24895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24895
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you define a unit that will error out (for example `ExecStart` doesn't start with absolute path), the unit won't be shown during the NixOS activation phase output.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L68 only lists active units.

That's understandable, I wonder how we could be a bit smarter and detect those that should be active, but aren't due to errors.

So `systemctl list-units --all --full` yields:

```
...
papertrail.service                                                          error     inactive dead      Papertrail.com log aggregation
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24895
