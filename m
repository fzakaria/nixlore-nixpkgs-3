From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Sat, 06 Oct 2018 20:47:31 +0000
Message-ID: <47898.c427605134@nixpkgs.nixlore.dev>
In-Reply-To: <47898@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#issuecomment-427605134
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Based on the definition it seems it will run on every login. I’m just not sure why we need the concept of a user activation script when a one shot user unit works just the same.

This is in contrast to system activation scripts which aren’t typically implementable as systemd units.

> On Oct 6, 2018, at 10:29 AM, Vladimír Čunát <notifications@github.com> wrote:
>
> The system activation script is ran once and with system privileges. This is to be ran for each (active) user with their privileges.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
