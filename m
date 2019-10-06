From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos hardware.steam-hardware.enable should add the uinput module to kernelModules
Date: Sun, 06 Oct 2019 02:07:44 +0000
Message-ID: <70471.c538705081@nixpkgs.nixlore.dev>
In-Reply-To: <70471@nixpkgs.nixlore.dev>
References: <70471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70471#issuecomment-538705081
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lhindir Sorry, I believe I was misleading.  I'm actually experiencing the exact same symptoms as you.

Without loading the `uinput` module (or making `/dev/uinput` read-writable), my controllers work in the Steam full-screen-mode menu thing.

However, the controllers don't work in the one game I own, Overcooked.  I haven't tried the controllers in other games.

@nyanloutre Do you have the `uinput` module loaded when you run steam?  (`lsmod | grep uinput`?)  Is that the reason you don't have to explicitly load `uinput`?
