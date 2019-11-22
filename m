From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Fri, 22 Nov 2019 22:35:57 +0000
Message-ID: <71554.c557719825@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-557719825
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed around with trying to get `vrcomposistor-launcher` to work with libcap. I am not sure if it could be related to the chroot being restricted or something related but I am not able to get it working either.

But I did find an alternative workaround which does not involve patching the vrclient libs
```
mv $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher.backup
ln -s $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor $HOME/.local/share/Steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher
```
