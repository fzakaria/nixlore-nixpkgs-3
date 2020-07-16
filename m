From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Thu, 16 Jul 2020 12:26:23 +0000
Message-ID: <87895.c659377538@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-659377538
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is still an issue with `firefox-wayland` on 20.03, even if I update the wrapper to set `MOZ_ENABLE_WAYLAND=1` instead. Setting `MOZ_DBUS_REMOTE=1` also does not change that.

I know this use to work, before updating to the latest stable (e.g. under 19.09 or 20.03pre), but I have not figured out what the underlying issue actually is.

And `libglvnd` is needed to have GL support in Firefox (see your `about:support`page for details).

I tried to triage the issues with pure `nix-shell` environments as suggest, but all attempts failed so far, as I was not able to get `firefox-wayland` to run in wayland mode at all from inside a pure shell.
