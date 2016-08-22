From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings could not find the registry key file
Date: Mon, 22 Aug 2016 15:48:52 +0000
Message-ID: <17810.c241457148@nixpkgs.nixlore.dev>
In-Reply-To: <17810@nixpkgs.nixlore.dev>
References: <17810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17810#issuecomment-241457148
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I have no experience with any of this, I've googled `"configuration.nix" bumblebee` and got _https://github.com/yamafaktory/nixos-configuration/blob/master/configuration.nix_, _https://gist.github.com/pallavagarwal07/ed1303355d48616de313a4eb1a47e058_ and _https://superuser.com/questions/1096307/how-to-configure-nixos-with-nvidia-on-an-optimus-laptop_ on the first page.

Looking at those examples, I think you're not supposed to override hardware.bumblebee.driver. Also, try the beta driver. Finally, make sure to reboot the system between changes. nixos-rebuild doesn't handle driver changes as gracefully as it does the user-land so the odd reboot at least while configuring things for the first time can't hurt ;)
