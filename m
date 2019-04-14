From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dde-daemon: init
Date: Sun, 14 Apr 2019 23:25:24 +0000
Message-ID: <59520.r226418737@nixpkgs.nixlore.dev>
In-Reply-To: <59520@nixpkgs.nixlore.dev>
References: <59520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59520#pullrequestreview-226418737
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the output of `dde-daemon` they're some other things
we need to care for.

* `.png` at `/var/cache/thumbnail`
Don't think we can get those file to an installed
system. Perhaps hardcode them in the source.

* `share/pam-configs` `etc/pam.d`
  This is configuration for some sort of
  pam module `dde-authority-pam`

* `/var/lib/polkit-1/localauthority/10-vendor.d/`
  See: https://www.freedesktop.org/software/polkit/docs/0.105/pklocalauthority.8.html
  I don't see anywhere in NixOS how this would be handled.
  Perhaps we can install them to `etc/polkit-1/localauthority`
  and use `environment.etc`.
