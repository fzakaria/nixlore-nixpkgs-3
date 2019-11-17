From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Sun, 17 Nov 2019 02:04:59 +0000
Message-ID: <71554.c554694209@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-554694209
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an extremely hack-ish workaround. I've tested this as working with a couple of VR games that use Proton (VTOLVR and Thrill of the Fight).

Run:
```
sed -i 's/LD_LIBRARY_PATH=/                /g' $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/vrclient.so
sed -i 's/LD_LIBRARY_PATH=/                /g' $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrclient.so
```
(getting the correct number of spaces in the above command is important--and this will break every time SteamVR updates)

Partial explanation:
The `vrclient.so` files have some strings such as:
`STEAM_RUNTIME=0 LD_LIBRARY_PATH= lsusb -d %x:%x > /dev/null`
`STEAM_RUNTIME= LD_LIBRARY_PATH= QT_PLUGIN_PATH= pidof`
and apparently their overriding the `LD_LIBRARY_PATH` like this seems to break things.
I don't have the logs conveniently available, but I recall seeing error messages about missing `libGL`, which is normally passed in to the steam environment with `LD_LIBRARY_PATH` pointing to `/run/opengl-driver/lib`.
It doesn't make a whole lot of sense why programs like `lsusb` or `pidof` would be complaining about missing libGL--but here we are.

The issue with setcap described in the earlier comments is still unresolved, however, but is not necessary in order to run some games. Presumably, we'd get better performance if that was fixed.
