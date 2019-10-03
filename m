From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager.service: Two services allocated for the same bus name org.freedesktop.NetworkManager, refusing operation.
Date: Thu, 03 Oct 2019 13:54:45 +0000
Message-ID: <70301.c537956077@nixpkgs.nixlore.dev>
In-Reply-To: <70301@nixpkgs.nixlore.dev>
References: <70301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70301#issuecomment-537956077
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~We were supposed to remove the network-manager.service for backwards compat this release anyway.~

~Will hopefully fix @mudrii~

Edit: that release note is actually in for 19.09
```
The NetworkManager systemd unit was renamed back from network-manager.service to
NetworkManager.service for better compatibility with other applications expecting this name.
The same applies to ModemManager where modem-manager.service is now called ModemManager.service again.
```

I bet with the systemd bump this creates issues just like with https://github.com/NixOS/nixpkgs/commit/f99bdb2b615da434e0f2814a5924a2aa6a7a1f66.
@dtzWill We can probably just make these `aliases` in the module as well?
