From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and OpenVPN not working together
Date: Sun, 31 Aug 2014 23:10:34 +0000
Message-ID: <3539.c54004394@nixpkgs.nixlore.dev>
In-Reply-To: <3539@nixpkgs.nixlore.dev>
References: <3539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3539#issuecomment-54004394
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working -- among other things I was missing the line `users.extraGroups.networkmanager.members = ["root"];`.

Here's the [relevant part of my config](https://github.com/seagreen/vivaine/blob/master/configuration.nix#L121) and here's [an English guide to what I did](https://github.com/seagreen/vivaine/blob/master/docs/vpn.md).

Thanks for the help guys.
