From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Mon, 05 Nov 2018 05:32:52 +0000
Message-ID: <48637.c435759918@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-435759918
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasoncarr0 

> Have been testing this a bit. I've noticed: The build seems to fail nondeterministically, but I can't seem to pinpoint where.

Which package fails to build for you?

> Desktop seems to work fine, but I'm having (libinput?) issues, my touchpad right-click doesn't work. I can't seem to rule out that that's unrelated (since I built the entire system off of your branch).

Maybe it is [this issue](https://github.com/NixOS/nixpkgs/issues/39675#issuecomment-385251134)?

@davidak 

> Why drop elementary-gtk-theme package? Maybe someone would like to use Xfce or GNOME with elementary style?

It was just moved. Unfortunately git diff cannot really handle rewrite-and-move.

> ```
> trace: Default desktop manager (pantheon) not found at evaluation time.
> These are the known valid session names:
>   services.xserver.desktopManager.default = "xterm";
>   services.xserver.desktopManager.default = "none";
> It's also possible the default can be found in one of these packages:
>   elementary-session-settings-5.0.3
> ```

This is known issue of https://github.com/NixOS/nixpkgs/pull/43992, see https://github.com/NixOS/nixpkgs/pull/43992#discussion_r206872898 and https://github.com/NixOS/nixpkgs/pull/43992#commitcomment-30087684 – nothing to worry about.
