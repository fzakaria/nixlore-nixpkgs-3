From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: power management is not loaded in plasma 5
Date: Sun, 02 Apr 2017 14:18:56 +0000
Message-ID: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Going into Power Management under system settings in plasma 5 shows an error message:

> Power Management configuration module could not be loaded.
> The Power Management Service appears not to be running.
> This can be solved by starting or scheduling it inside "Startup and Shutdown"

Checking under "Startup and Shutdown" there is no Power Management service.
I tried to enable powerManagement and upower.

```
ps aux | grep upower
root      1125  0.0  0.0 283452  6536 ?        Ssl  12:55   0:00 upowerd
```

`/nix/store/dj9gwhvb0nnbi8zyhbl2r84i5d7m66la-powerdevil-5.8.6/lib/libexec/org_kde_powerdevil`

Seems to be running too.
## Technical details
I'm running 17.09.git.88da9ab (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24563
