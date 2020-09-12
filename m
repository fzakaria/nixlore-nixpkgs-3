From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RetroShare appimage fails with appimage-run: libtasn1.so.6: cannot open shared object file
Date: Sat, 12 Sep 2020 09:25:11 +0000
Message-ID: <46447.c691454286@nixpkgs.nixlore.dev>
In-Reply-To: <46447@nixpkgs.nixlore.dev>
References: <46447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46447#issuecomment-691454286
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although for the record and after further testing, I'd like to add that even if it launches, the Retroshare AppImage cannot establish connectivity in any way.

~~Opening port 4757 on both TCP and UDP in NixOS's firewall has **failed to fix the issue**. (This is the port that Retroshare seems to use for peer discovery. I don't know the DHT connection mechanism.)~~

~~This AppImage should therefore be considered **non-functional**.~~

~~EDIT: After some further testing I managed to get the AppImage to bootstrap into the DHT and connect to a friend. The issue is a combination of UPnP being blocked by NixOS' firewall (I used the code in [this comment](https://github.com/NixOS/nixpkgs/pull/45045#issuecomment-416030795) to allow UPnP through), and a missing `bdboot.txt` file to bootstrap into the DHT (which you can get [here](https://github.com/RetroShare/RetroShare/blob/master/libbitdht/src/bitdht/bdboot.txt)).~~

EDIT 2: Okay, so for the lost souls like me, this is my final solution: The most important thing you want in order to connect to the retroshare network is that `bdboot.txt` file (it's a list of DHT bootstrap nodes). Unfortunately, the one I linked before doesn't seem to work. So, grab it from a previous install, a friend, anywhere, but find one that works. [Here is mine](https://github.com/NixOS/nixpkgs/files/5214281/bdboot.txt), I ripped it off of the official OBS package for Ubuntu. Once you have that, you should be good to go.

Then, if you want to have full connectivity, you may allow UPnP through your firewall, here is how I do it:

```nix
# /etc/nixos/configuration.nix
{
  networking.firewall.allowedUDPPorts = [
    1900  # RetroShare UPnP
  ];
}
```

(UPnP lets your computer ask your NAT to open ports for it, I think that speeds up peer discovery?)
