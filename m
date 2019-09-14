From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Sat, 14 Sep 2019 12:53:57 +0000
Message-ID: <68147.c531477618@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-531477618
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think having `wifi.backend` unset makes it not manage wpa_supplicant, `unmanaged = [ "*"];` will probably do this. So I can drop that being `null`.

Though I think https://github.com/NixOS/nixpkgs/commit/b4044a3f2a56b95e76e8091a8e5d9c52fa24a3b6 doesn't work as expected.
With
```
networking.networkmanager.enable = true;  
networking.wireless.enable = true;
```

I don't get the assertion message.
