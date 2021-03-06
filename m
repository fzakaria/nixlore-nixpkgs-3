From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Sat, 06 Mar 2021 15:13:20 +0000
Message-ID: <71554.c791969690@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-791969690
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m4tsa's suggestion worked and I was able to get SteamVR running last night.

```bash
ln -s $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor  
$HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher
setcap CAP_SYS_NICE+ep ~/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher
```

Btw, you only need to do this once unless you reinstall SteamVR or SteamVR updates.
