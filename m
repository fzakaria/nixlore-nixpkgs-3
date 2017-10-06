From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: better tor config
Date: Fri, 06 Oct 2017 10:00:04 +0000
Message-ID: <28338.c334712669@nixpkgs.nixlore.dev>
In-Reply-To: <28338@nixpkgs.nixlore.dev>
References: <28338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28338#issuecomment-334712669
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should have been in the release notes as a backwards incompatibility. When updating my Tor relay today from 17.03 I got
> ```
> error: The option `services.tor.relay.role' is used but not defined.
> ```
>
> Wasn't difficult to fix by adding a `role = "relay"` to my configuration but it took me by surprise.

It's not an incompatibility, it was put there intentionally to make you
think twice before enabling anything relay when you enable it the first
time and to make you review your `services.tor` config when you had it
enabled before (since a lot has changed). See the doc strings and Dmitry
Bogatov's case.
