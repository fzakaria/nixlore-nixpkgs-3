From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam adds support for Linux namespaces
Date: Mon, 11 Nov 2019 13:32:27 +0000
Message-ID: <73191.c552447036@nixpkgs.nixlore.dev>
In-Reply-To: <73191@nixpkgs.nixlore.dev>
References: <73191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73191#issuecomment-552447036
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running steam beta (which includes support for the namespacing you mentioned) on NixOS, I receive the following errors:

```
Running Steam on nixos 19.09.1125.d628521d0b7 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Error: You are missing the following 32-bit libraries, and Steam may not run:
libva.so.2
libva.so.2
libva-x11.so.2
/home/wucke13/.local/share/Steam/ubuntu12_32/steam
Installing breakpad exception handler for appid(steam)/version(1573176642)
Installing breakpad exception handler for appid(steam)/version(1573176642)
Installing breakpad exception handler for appid(steam)/version(1573176642)
Failed to load steamui.so - dlerror(): libva.so.2: cannot open shared object file: No such file or directory
Installing breakpad exception handler for appid(steam)/version(1573176642)
Installing breakpad exception handler for appid(steam)/version(1573176642)
[2019-11-11 14:24:14] Startup - updater built Nov  7 2019 23:57:30
[2019-11-11 14:24:14] Opted in to client beta 'publicbeta' via beta file
You are in the 'publicbeta' client beta.
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2019-11-11 14:24:14] Checking for update on startup
[2019-11-11 14:24:14] Checking for available updates...
[2019-11-11 14:24:14] Downloading manifest: client-download.steampowered.com/client/steam_client_publicbeta_ubuntu12
[2019-11-11 14:24:14] Download skipped by HTTP 304 Not Modified
[2019-11-11 14:24:14] Nothing to do
[2019-11-11 14:24:14] Verifying installation...
[2019-11-11 14:24:14] Performing checksum verification of executable files
[2019-11-11 14:24:15] Verification complete
[2019-11-11 14:24:17] Shutdown
```
So we probably should ~add `libva.out`  to the steam derivation~ look into this issue too.
