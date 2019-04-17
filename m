From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Wed, 17 Apr 2019 08:11:10 +0000
Message-ID: <58173.c483983587@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-483983587
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is very strange, I just built my system against this fork with `nixos-rebuild -I ~/nixpkgs switch` and added only `hardware.brillo.enable = true` and I get the following output:
```
brillo -A 5 -v 1 
!ERR: src/file.c:191	file_read():	fopen: No such file or directory: '/home/alex/.cache/brillo/backlight.intel_backlight.mincap'
```
But my screen gets brighter.

For the error above I am trying to get a fix upstream https://gitlab.com/cameronnemo/brillo/merge_requests/4
