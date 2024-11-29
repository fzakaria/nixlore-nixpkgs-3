From: "wxyangf" <wxyangf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: light is not working withough root
Date: Fri, 29 Nov 2024 02:48:14 +0000
Message-ID: <48623.c2506999771@nixpkgs.nixlore.dev>
In-Reply-To: <48623@nixpkgs.nixlore.dev>
References: <48623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48623#issuecomment-2506999771
X-GitHub-Login: wxyangf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey same issue here seems like this might be an amd related issue? here's the verbose log

```

[username@hostname:/etc/nixos]$ light -U 10 -v 3
helpers.c:22: Error: could not open '/home/username/.config/light/targets/sysfs/backlight/auto/minimum' for reading
helpers.c:22: Error: Verify it exists with the right permissions
helpers.c:46: Error: could not open '/sys/class/backlight/amdgpu_bl1/brightness' for writing
helpers.c:46: Error: Verify it exists with the right permissions
impl/sysfs.c:133: Error: failed to write to sysfs device
light.c:944: Error: failed to write to target
main.c:20: Error: Execution failed

[username@hostname:/etc/nixos]$ groups
users wheel video dialout networkmanager docker
```
