From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: Can't connect to VPN
Date: Thu, 04 Jul 2019 09:21:16 +0000
Message-ID: <64259.c508409790@nixpkgs.nixlore.dev>
In-Reply-To: <64259@nixpkgs.nixlore.dev>
References: <64259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64259#issuecomment-508409790
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so this is because `gnome-keyring` is improperly configured for Pantheon and LightDM.
Specifically a keyring isn't created on Login or unlocked.

Quoting Arch Wiki on NetworkManager and GNOME Keyring
> The keyring daemon has to be started and the keyring needs to be unlocked for the following to work.
> Furthermore, NetworkManager needs to be configured not to store the password for all users. Using GNOME nm-applet, run nm-connection-editor from a terminal, select a network connection, click Edit, select the Wifi-Security tab and click on the right icon of password and check Store the password only for this user.

Pretty sure both Pantheon and GNOME3 are using `nm-connection-editor` and this applies to storing any secret. So for any connection to work you have to use `Store the password for all users` or enter it manually every time.

To fix this we need something like https://github.com/NixOS/nixpkgs/commit/5b9895b1a077c5c431b08a88749a4958472cab3c

Additionally `nm-applet` isn't handling this failure for VPN connection as gracefully as it could.
(nmtui would just have you enter the password manually)
