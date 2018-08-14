From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop won't suspend, just locks up
Date: Tue, 14 Aug 2018 22:32:41 +0000
Message-ID: <31831.c413037318@nixpkgs.nixlore.dev>
In-Reply-To: <31831@nixpkgs.nixlore.dev>
References: <31831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31831#issuecomment-413037318
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spoke too soon. Issue reappeared after adding the following:

``boot.blacklistedKernelModules = [ "i2c-hid" ];``

Note that without this module being blacklisted the touchpad on my dell won't work.
Rolling this change back allows me to suspend & resume again, though not use the touchpad.
