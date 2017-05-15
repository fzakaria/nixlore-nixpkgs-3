From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 15 May 2017 20:06:02 +0000
Message-ID: <24314.c301589173@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301589173
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must be because we decided to do the preinit configuration for login
shells only. Changing that is an easy fix to test, but I won't have the
right kind of connectivity to fix it until next week unless they're selling
WiFi access on this ship. :-\

On Mon, May 15, 2017, 12:58 PM Sean Parsons <notifications@github.com>
wrote:

> @therealpxc <https://github.com/therealpxc> So I've just started seeing
> this with git annex:
>
> Please make sure you have the correct access rights
> and the repository exists.
> fish: Unknown command 'git-receive-pack /home/sean/'
> fish: git-receive-pack '/home/sean/'
>       ^
> fatal: Could not read from remote repository.
>
> I'm surmising it's the same thing as what's going on with mosh, which
> makes me think it's a general issue with non interactive shells.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301587124>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ADCJblzOBIuwKQ9Lu5NiuK_9aQ8DMlNZks5r6K5pgaJpZM4MpDCu>
> .
>
