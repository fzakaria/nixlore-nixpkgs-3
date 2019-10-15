From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager docs erroneously state you can't use networking.wireless
Date: Tue, 15 Oct 2019 03:34:21 +0000
Message-ID: <71161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71161
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since https://github.com/NixOS/nixpkgs/commit/b4044a3f2a56b95e76e8091a8e5d9c52fa24a3b6 you can use NetworkManager and `networking.wireless.enable`.
The precondition to this is you must set those interfaces to be ignored by NetworkManager with
```
networking.networkmanager.unmanaged = [
 "*-foo-bar"
];
```
The relevant part of the documentation is here
* https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/network-manager.xml#L39

> `networking.networkmanager` and `networking.wireless`
   (WPA Supplicant) cannot be enabled at the same time: you can still connect
   to the wireless networks using NetworkManager.

This should instead be replaced with how to use them together if desired.
An example use-case would be nice as well.

Note also there's an assertion message
* https://github.com/NixOS/nixpkgs/blob/b4044a3f2a56b95e76e8091a8e5d9c52fa24a3b6/nixos/modules/services/networking/networkmanager.nix#L384

But this doesn't serve as documentation for users to configure their systems.

cc @JohnAZoidberg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71161
