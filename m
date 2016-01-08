From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplified totalmem calculation for zram.nix
Date: Fri, 08 Jan 2016 05:41:10 +0000
Message-ID: <11737.c169902278@nixpkgs.nixlore.dev>
In-Reply-To: <11737@nixpkgs.nixlore.dev>
References: <11737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11737#issuecomment-169902278
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that instead of setting PATH, it should call the full path directly.

```
totalmem=$(${pkgs.gnugrep}/bin/grep 'MemTotal: ' /proc/meminfo | ${pkgs.gawk}/bin/awk '{print $2}')
```
