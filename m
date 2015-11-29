From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Sun, 29 Nov 2015 11:50:19 +0000
Message-ID: <11079.c160409572@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-160409572
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"...When a jack server starts, it should setup those /run/jack\* paths and symlink the correct..."

That is not an option. jack-clients can auto-start the server. The mechanism is provided by libjack.

jack-client loads libjack... libjack tries to connect to server..  if the server is not running -> auto-start (libjack2 uses dbus for that, libjack1 a custom mechanism to launch the server).
