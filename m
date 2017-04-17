From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-vconsole-setup.service seems to get started after every switch
Date: Mon, 17 Apr 2017 19:41:30 +0000
Message-ID: <23118.c294569525@nixpkgs.nixlore.dev>
In-Reply-To: <23118@nixpkgs.nixlore.dev>
References: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118#issuecomment-294569525
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I can reproduce this on my laptop running 17.03. Oddly enough if I execute `nixos-rebuild switch` from tty1 it prints `the following new units were started: systemd-vconsole-setup.service` each time. If I execute it from any other tty or from graphical session I can't get the message to show at all even though ` systemctl status systemd-vconsole-setup.service` reports the service has been started again. Not sure what to make of that but thought I would leave a comment in case it provides any clues.
