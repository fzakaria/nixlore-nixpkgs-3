From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Sat, 04 Nov 2017 08:45:51 +0000
Message-ID: <31075.c341881392@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341881392
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the font issue is fixed with this solution, but it segmentation faults with the error:

```bash
/home/fusion809/Jagex/launcher/rs2client: relocation error: /nix/store/yydnhs7migvlbl48wpsxan1yvq2icbr9-glibc-2.25-49/lib/libresolv.so.2: symbol __res_maybe_init, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference
result/bin/runescape-launcher: line 14: 10691 Segmentation fault      (core dumped) /nix/store/b7scrq1jhja9s1gnclp0p9ycik5x01cg-runescape-launcher-2.2.4/share/games/runescape-launcher/runescape --configURI $configURI $@
```

and exits.
