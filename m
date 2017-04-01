From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Sat, 01 Apr 2017 20:43:09 +0000
Message-ID: <23034.c290945925@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-290945925
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey nice! This also fixes the error I recently experienced with games ported by Feral Interactive like Deus Ex Mankind Devided, Hitman, MadMax and Tomb Raider, which all have a similar launcher.

```
...
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561197973402038 [API loaded no]
>>> Adding process 2804 for game ID 234140
Installing breakpad exception handler for appid(gameoverlayui)/version(20170330221952)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
/home/bara/archive/steam/steamapps/common/Mad Max/bin/MadMax: relocation error: /home/bara/archive/steam/steamapps/common/Mad Max/bin/../lib/x86_64/libcurl.so.4: symbol ENGINE_load_builtin_engines, version OPENSSL_1.0.0 not defined in file libcrypto.so.1.0.0 with link time reference
Game removed: AppID 234140 "Mad Max", ProcID 2804 
```
