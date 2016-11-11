From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Added an option to set default systemd.exec config
Date: Fri, 11 Nov 2016 09:37:16 +0000
Message-ID: <20335.c259918765@nixpkgs.nixlore.dev>
In-Reply-To: <20335@nixpkgs.nixlore.dev>
References: <20335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-259918765
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other examples would be Personality=s390x (what uname reports);
setting TTYPath=/dev/tty3 and StandardOutput=tty; or Environment="some env
vars here".

In my case of NoNewPrivileges, I'm going to set it to lock my box down, and
also be using it to see just how much _actually_ breaks; if something
breaks I'll try to fix them.

On Fri, 11 Nov 2016 at 19:29 Eelco Dolstra notifications@github.com wrote:

> What's the use case for this? The example of setting NoNewPrivileges
> globally seems like it would break at least some services. In general, it
> seems hard to reason about the correctness of setting an option for all
> units.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-259917352, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AB2crEwUqlZtHmMzNYddxGsa2TnKmycJks5q9DWDgaJpZM4KvZ9d
> .
