From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome insists to open .html files with "Signal Desktop" application eventhough it has no association
Date: Wed, 29 Apr 2020 12:51:47 +0000
Message-ID: <86314.c621183442@nixpkgs.nixlore.dev>
In-Reply-To: <86314@nixpkgs.nixlore.dev>
References: <86314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86314#issuecomment-621183442
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look, this seems to be an upstream issue and due to the dash in the `signal-desktop.desktop` file: https://github.com/signalapp/Signal-Desktop/issues/3602

This should be fixed in https://github.com/signalapp/Signal-Desktop/commit/1ad862a264825d1adee8e0cf715fa047bb1f794e, but for some reason the `.deb` archive still contains the old file. I didn't have a closer look though. Feel free to investigate this further and submit a PR if required ;)
