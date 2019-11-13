From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Wed, 13 Nov 2019 11:04:52 +0000
Message-ID: <71554.c553354326@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-553354326
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the issue with a Valve Index HMD.

`Error: setcap of vrcompositor-launcher failed.`

I see the SteamVR Home and i can launch a game, but the game is not streamed to the HMD.

```
gamestream/gamestreamsystem.cpp (829) : Assertion Failed: pState->m_nProcess == nProcess
gamestream/gamestreamsystem.cpp (829) : Assertion Failed: pState->m_nProcess == nProcess
gamestream/gamestreamsystem.cpp (829) : Assertion Failed: pState->m_nProcess == nProcess
 SDL_GetWindowWMInfo failed
 SDL_GetWindowWMInfo failedMain.cpp (332) : Assertion Failed: Fatal Error:  SDL_GetWindowWMInfo failed
Main.cpp (332) : Assertion Failed: Fatal Error:  SDL_GetWindowWMInfo failed
Installing breakpad exception handler for appid(steam)/version(1573019481)
crash_20191113104336_120.dmp[9621]: Uploading dump (out-of-process)
/tmp/dumps/crash_20191113104336_120.dmp
crash_20191113104336_120.dmp[9621]: Finished uploading minidump (out-of-process): success = yes
crash_20191113104336_120.dmp[9621]: response: CrashID=bp-94dc8d4c-8896-4687-9e72-8919b2191113
crash_20191113104336_120.dmp[9621]: file ''/tmp/dumps/crash_20191113104336_120.dmp'', upload yes: ''CrashID=bp-94dc8d4c-8896-4687-9e72-8919b2191113''
Exiting on SPEW_ABORT
VR Server (v1573603529)
```

See the full log: [steamlog.txt](https://github.com/NixOS/nixpkgs/files/3840752/steamlog.txt)

---

Running Steam on nixos 19.09.1208.ef8c34c4721
