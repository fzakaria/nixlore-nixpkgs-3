From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: blank UI
Date: Mon, 03 Dec 2018 10:06:43 +0000
Message-ID: <47608.c443655051@nixpkgs.nixlore.dev>
In-Reply-To: <47608@nixpkgs.nixlore.dev>
References: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608#issuecomment-443655051
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst effected by the same issue. Tried the suggested steps above, still see @shosti 's screenshot.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.16, NixOS, 18.09.git.b041bfefbc8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"home-manager, nixos-19.03pre158246.6141939d6e0"`
 - channels(flokli): `"nixpkgs-19.03pre157960.722fcbbb80b"`
 - nixpkgs: `/home/flokli/.nix-defexpr/channels/nixpkgs`
```

(I rebuild with `-I nixpkgs` pointing to channels/nixos-18.09 (db561c90ef34cc64287ee1c366ab9eec85b2af50)), and passed the channels tarball to `nix-env` when trying what @danbst suggested)

Zoom on startup:
```
zoom started.
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-flokli'
[CZPClientLogMgr::LogClientEnvironment] [MacAddr: 44:85:00:15:DD:FD][client: Linux][OS: NixOS 18.09.git.b041bfefbc8 (Jellyfish)][Hardware: CPU Core:4 Frenquency:2.7 G Memory size:32038MB CPU Brand:Intel(R) Core(TM) i7-6820HQ CPU @ 2.70GHz GPU Brand:][Req ID: ]
Linux Client Version is 2.4.129780.0915
QSG_RENDER_LOOP is 
XDG_CURRENT_DESKTOP = ;   GDMSESSION = 
Graphics Card Info:: 00:02.0 VGA compatible controller: Intel Corporation HD Graphics 530 (rev 06)
Zoom package arch is 64bit, runing OS arch is x86_64
AppIconMgr::systemDesktopName log Desktop Name:
```
