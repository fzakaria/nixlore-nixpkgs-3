From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Mon, 16 Dec 2019 13:29:31 +0000
Message-ID: <53843.c566061185@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-566061185
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark: I upgraded from 19.09 to nixos-unstable, and added this to my configuration:

```
services.xserver = {
      enable = true;
      libinput.enable = true;
      displayManager.sddm.enable = true;
};
```

After deleting an old `~/.config/i3/config`, sway started just fine out of the box. After this change my gpg pinentry windows changed to be more plasma-ey, but I'm assuming that isn't unsurprising. I did have to select "sway" in the drop-down by hand each boot, but since I erase my `/` on every boot I'm assuming that is normal too :).
