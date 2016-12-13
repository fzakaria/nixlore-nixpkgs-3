From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SHENZHEN I/O on Steam
Date: Tue, 13 Dec 2016 00:08:25 +0000
Message-ID: <21109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21109
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SHENZHEN I/O game on Steam launches after overriding `LD_LIBRARY_PATH`. Sadly this means it can't then load libGL on NixOS. I had to modify the launcher script under `~/.steam/steam/steamapps/common/SHENZHEN IO/Shenzhen` so that it would prepend, instead of override:

```bash
export LD_LIBRARY_PATH=$STEAM_LD_LIBRARY_PATH${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
```

I emailed this to the creator of the game but they indicated that NixOS is not supported and so may not be able to do any work for it.

Do we have any mechanism for patching a Steam game ourselves?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21109
