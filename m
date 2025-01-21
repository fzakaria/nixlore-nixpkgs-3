From: "imran-iq" <imran-iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Tue, 21 Jan 2025 00:35:02 +0000
Message-ID: <84105.c2603408959@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-2603408959
X-GitHub-Login: imran-iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into issues here too.

I am not sure what to do, the serial-getty@ service only ever ends up being `enabled-runtime` meaning after a reboot I can no longer login via serial.

I tried forcing the service to be enabled but it ends up in a bad config state (TERM is empty/wrong value, baud always ends up being like 9600).

Is there a way to have the serial login work after a reboot properly? On arch I just had to set the kernel parameter + enable the serial-getty@ service and everything worked as expected
