From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Mon, 24 Apr 2017 08:20:20 +0000
Message-ID: <24172.c296572101@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-296572101
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM works again on my notebooks, no idea why though. Even the `systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]` is no longer necessary for me. I am using nixos unstable ( f0fac3b578086066b47360de17618448d066b30e ).

EDIT: The problem is back again, I had to re-add `systemd.targets."multi-user".conflicts = [ "getty@tty1.service" ]`.
