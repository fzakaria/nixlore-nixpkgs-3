From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/displayManager: add waylandSessions option
Date: Fri, 01 Jan 2027 13:59:15 +0000
Message-ID: <608200.c8282601897@nixpkgs.nixlore.dev>
In-Reply-To: <608200@nixpkgs.nixlore.dev>
References: <608200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608200#issuecomment-8282601897
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would definitely prefer the API to expose the full .desktop file surface

Each session definition now accepts arbitrary keys.

I didn't want this initially, because the option also had a `type` to choose between X11 and Wayland, and it would be confusing next to the `Type` key. I also didn't want to nest the keys under something like `settings`.

To avoid both, I made the option Wayland-only and renamed it to `waylandSessions`. Custom X11 sessions can already be defined with `services.xserver.displayManager.session`, although it doesn't accept arbitrary keys.
