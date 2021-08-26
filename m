From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Thu, 26 Aug 2021 11:44:07 +0000
Message-ID: <87895.c906335018@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-906335018
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There isn't. The only thing `firefox-wayland` does is set `MOZ_ENABLE_WAYLAND` (hence why it does not matter that the above solution uses `pkgs.firefox` since it also sets that env var).

The relevant part is likely the `MOZ_DBUS_REMOTE`. See: https://mastransky.wordpress.com/2020/03/16/wayland-x11-how-to-run-firefox-in-mixed-environment/
