From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.enable = true is underspecified
Date: Tue, 21 Feb 2017 08:30:45 +0000
Message-ID: <22734.c281276832@nixpkgs.nixlore.dev>
In-Reply-To: <22734@nixpkgs.nixlore.dev>
References: <22734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22734#issuecomment-281276832
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, there is no good way to enable/disable systemd user services for individual users via `configuration.nix` (`systemd.user.services.<name>.wantedBy`). It's either all users or none.

That's why the other option `services.emacs.install` exists -- so the service is installed but not automatically started. It's available for manually starting with `systemctl --user start`.

Do you think there's anything we could add to the option descriptions?

There are a few issues already in the tracker about systemd user services and I'm sure we'll get it sorted out eventually.
