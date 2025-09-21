From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Sun, 21 Sep 2025 21:04:50 +0000
Message-ID: <69338.c3316261996@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-3316261996
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone figured out a replacement with systemd-run/run0? I wanted to create a policy so that commands with a prefix:

```
systemd-run --scope -p AllowedCPUs=0-7 --slice=whatever.slice -- chrt -f 1 sudo -Eu $USER ...
```

Would be auto-accepted by polkit (I think that should be secure except for the denial of service if you misconfigure AllowedCPUs? maybe needs hardcoded binary paths to /run/current-system/sw/bin?), but systemd-run uses the generic `org.freedesktop.systemd1.manage-units` policy which just exposes the unit name and verb - `start` in this case. So there's no way to match on the prefix and validate the specific command being run as far as I can see.
