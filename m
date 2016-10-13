From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avahi-daemon is stopped after suspend/resume cycle
Date: Thu, 13 Oct 2016 19:32:01 +0000
Message-ID: <19525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19525
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When the system is put to sleep (suspend) and resumed again, then the avahi daemon service is stopped. 
## Related effects

Avahi is commonly required to find network printers, so if you are noticing that CUPS says something along the lines of "couldn't locate printer foobar.local" after resuming from suspend, then you are affected by this bug as well. 
## Cause

The reason for this is the following line in the service configuration of `avahi-daemon.service`:

```
~ (master=) systemctl show avahi-daemon | grep PartOf
PartOf=post-resume.target
```

This means that any stop event sent to `post-resume.target` is propagated to the avahi daemon.

To fix this bug, we need to investigate what the intention of setting that option was and figure out a way to implement what was intended, because the current behavior is just broken.

The option was added as part of cdd7310a503481e3c40266be45b6b8256d95ecbd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19525
