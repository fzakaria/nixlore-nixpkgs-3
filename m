From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: downgrades kodiPlugin.joystick to compatible version 1.3.2
Date: Wed, 25 Oct 2017 12:07:57 +0000
Message-ID: <30790.c339308590@nixpkgs.nixlore.dev>
In-Reply-To: <30790@nixpkgs.nixlore.dev>
References: <30790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30790#issuecomment-339308590
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #25490 
I am not shure if kodi can access the plugins from the system path without linking them kodi's home directory plugin path, but that would be a separate more generic plugin issue.

at least if you link the created plugin directory with that version to your home plugin path and you have the original skin in kodi (so you can open the input configuration dialog in kodi) and you setup the buttons through that dialog it works. while 1.3.6 has a incompatible abi, 1.3.2 is the correct version that is compatilbe with Krypton!

technicaly it should work with 17.03 too, could not test it, didnt realise that I had to use the original kodi skin to be able to use the joystick configuration dialog, but than it should work. Can't see that patch have any negative side effects, so depending on your policy I would suggest merge it with the 17.03 branch too.
