From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Sat, 02 May 2020 13:14:10 +0000
Message-ID: <86581.c622951895@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-622951895
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find! Of course, `/etc/udev/rules.d` is read-only on NixOS.

Even on non-NixOS, these rules will stay around on the disk on a reboot. Is that intended behaviour?

If it's not, I wonder if it would make sense to have udev load rules from `/run/udev/rules.d` (or another, ephemeral location) as well.

Care to open a discussion upstream?
