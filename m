From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many systemd units are not-found after fresh install
Date: Sat, 13 Jun 2020 10:39:24 +0000
Message-ID: <88597.c643605108@nixpkgs.nixlore.dev>
In-Reply-To: <88597@nixpkgs.nixlore.dev>
References: <88597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88597#issuecomment-643605108
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As written in https://github.com/NixOS/nixpkgs/issues/90188, some of these missing units seem to be already caused by upstream units - you might want to check the `systemd/systemd` issue tracker regarding those, and whether these should be considered an error.

The `tmp.mount` one is a good example of such a thing.

These occurences might also be configuration-specific - we currently build systemd without cryptsetup (work ongoing in https://github.com/NixOS/nixpkgs/pull/66856), but [`systemd-ask-password-console.path`](https://github.com/systemd/systemd/blob/master/units/systemd-ask-password-console.path) and [`systemd-ask-password-wall.path`](https://github.com/systemd/systemd/blob/master/units/systemd-ask-password-wall.path) unconditionally refer to `cryptsetup.target`. This should be rendered by meson, and made conditional on whether systemd is built with cryptsetup support or not.

Happy to fix these warnings where we cause them (as we did in https://github.com/NixOS/nixpkgs/pull/87742), but we shouldn't try to patch around systemd downstream if it's caused upstream.
